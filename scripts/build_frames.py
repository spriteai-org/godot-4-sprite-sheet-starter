"""Build the four SpriteFrames resources or check them with --check."""

import argparse
import json
from pathlib import Path
import re
import struct


ROOT = Path(__file__).resolve().parents[1]
SPRITES = ROOT / 'assets/sprites'
EXPECTED_PACKS = ['pixel-wren', 'wren', 'slime', 'goblin']
PNG_HEADER = b'\x89PNG\r\n\x1a\n\x00\x00\x00\x0dIHDR'


def read_json(path):
    return json.loads(path.read_text(encoding='utf-8'))


def png_size(path):
    with path.open('rb') as file:
        header = file.read(24)
    if len(header) != 24 or header[:16] != PNG_HEADER:
        raise ValueError(f'Invalid PNG header in {path.name}')
    return struct.unpack('>II', header[16:24])


def prepare_resources(pack):
    pack_id = pack['id']
    textures, regions, animations = [], [], []
    for motion in pack['moves']:
        name = motion['move']
        texture_id = f'Texture_{name}'
        png = SPRITES / pack_id / f'{name}.png'
        atlas = read_json(png.with_suffix('.json'))
        width, height = png_size(png)
        meta = atlas['meta']
        if meta['image'] != png.name or meta['size'] != {'w': width, 'h': height}:
            raise ValueError(f'{pack_id}/{name}: atlas and PNG disagree')
        frames = list(atlas['frames'].items())
        tags = meta['frameTags']
        if (len(frames) != motion['frames'] or len(tags) != 1 or tags[0] !=
                {'name': name, 'from': 0, 'to': len(frames) - 1, 'direction': 'forward'}):
            raise ValueError(f'{pack_id}/{name}: frame count or order disagrees with index.json')

        png_path = png.relative_to(ROOT).as_posix()
        textures.append(f'[ext_resource type="Texture2D" path="res://{png_path}" id="{texture_id}"]')
        frame_refs = []
        for index, (frame_name, record) in enumerate(frames):
            x, y, w, h = (record['frame'][key] for key in ('x', 'y', 'w', 'h'))
            if (frame_name != f'{name}_{index:02d}' or record['rotated'] or record['trimmed']
                    or type(record['duration']) is not int or record['duration'] <= 0
                    or any(type(value) is not int for value in (x, y, w, h))
                    or w != motion['cell'] or h != motion['cell']
                    or x < 0 or y < 0 or x + w > width or y + h > height):
                raise ValueError(f'{pack_id}/{frame_name}: the frame region or duration is invalid')
            frame_id = f'Frame_{frame_name}'
            regions.append('\n'.join([
                f'[sub_resource type="AtlasTexture" id="{frame_id}"]',
                f'atlas = ExtResource("{texture_id}")', f'region = Rect2({x}, {y}, {w}, {h})',
                'filter_clip = true',
            ]))
            # Godot measures an individual frame in multiples of the animation frame interval.
            duration = record['duration'] / motion['ms']
            frame_refs.append(f'{{"duration": {duration:.10g}, "texture": SubResource("{frame_id}")}}')
        speed = 1000 / motion['ms']
        loop = 'false' if name in ('jump', 'attack') else 'true'
        animations.append(',\n'.join([
            '{"frames": [\n' + ',\n'.join(frame_refs) + ']',
            f'"loop": {loop}', f'"name": &"{name}"', f'"speed": {speed:.10g}' + '}',
        ]))
    return '\n\n'.join([
        f'[gd_resource type="SpriteFrames" load_steps={1 + len(textures) + len(regions)} format=3]',
        '\n'.join(textures), *regions, '[resource]\nanimations = [\n' + ',\n'.join(animations) + '\n]',
    ]) + '\n'


def check_paths():
    candidates = [ROOT / 'project.godot', *ROOT.glob('scenes/*.tscn'),
                  *ROOT.glob('resources/*.tres'), *ROOT.glob('scripts/*.gd')]
    count = 0
    for source in candidates:
        for name in re.findall(r'"res://([^"]+)"', source.read_text(encoding='utf-8')):
            if '%' in name:
                continue
            path = ROOT / name
            if not path.resolve().is_relative_to(ROOT) or not path.is_file():
                raise ValueError(f'{source.name} refers to an absent project file: {name}')
            count += 1
    return count


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    packs = read_json(SPRITES / 'index.json')
    if [pack['id'] for pack in packs] != EXPECTED_PACKS:
        raise ValueError('The four sprite packs must be present in demo order')
    for pack in packs:
        destination = ROOT / 'resources' / (pack['id'] + '.tres')
        content = prepare_resources(pack)
        if args.check:
            if destination.read_bytes() != content.encode('utf-8'):
                raise ValueError(f'{destination.name} does not match the source atlas data')
        else:
            destination.write_text(content, encoding='utf-8')
    references = check_paths()
    motion_count = sum(len(pack['moves']) for pack in packs)
    frame_count = sum(move['frames'] for pack in packs for move in pack['moves'])
    print(f'Validated {len(packs)} packs, {motion_count} animations, {frame_count} frames and {references} project references.')


if __name__ == '__main__':
    main()
