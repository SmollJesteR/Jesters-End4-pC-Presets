#!/usr/bin/env python3
"""
Persona 3 Portable (FeMC) Infinite Battle Cut-In Generator
----------------------------------------------------------
Generates a 96-frame @ 30fps transparent RGBA animated WebP cut-in banner
(852x204) from any Kotone Shiomi horizontal cut-in PNG/TGA image.

Usage:
    python3 scripts/build_cutin_anim.py --input path/to/cutin.png --output kotone_cutin_anim.webp
"""
import argparse
import math
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont


def chroma_shift(img_rgba: Image.Image, shift_px: int) -> Image.Image:
    if shift_px <= 0:
        return img_rgba
    arr = np.array(img_rgba)
    out = np.zeros_like(arr)
    s = int(shift_px)
    h, w, _ = arr.shape
    out[:, s:, 0] = arr[:, : w - s, 0]
    out[:, :, 1] = arr[:, :, 1]
    out[:, : w - s, 2] = arr[:, s:, 2]
    out[:, :, 3] = np.maximum(
        arr[:, :, 3],
        np.maximum(
            np.pad(arr[:, : w - s, 3], ((0, 0), (s, 0))),
            np.pad(arr[:, s:, 3], ((0, 0), (0, s))),
        ),
    )
    return Image.fromarray(out, "RGBA")


def build_cutin_webp(input_path: str, output_path: str, width: int = 852, height: int = 204, fps: int = 30) -> None:
    frames_count = 96
    frame_ms = int(round(1000 / fps))

    src_raw = Image.open(input_path).convert("RGBA")
    bbox = src_raw.getbbox()
    if bbox:
        src_raw = src_raw.crop(bbox)

    font_candidates = [
        "/usr/share/fonts/TTF/JetBrainsMonoNerdFont-Bold.ttf",
        "/usr/share/fonts/noto/NotoSans-Bold.ttf",
        "/usr/share/fonts/TTF/DejaVuSans-Bold.ttf",
    ]
    font_path = next((p for p in font_candidates if os.path.exists(p)), None)
    f_tag = ImageFont.truetype(font_path, 16) if font_path else ImageFont.load_default()

    rng = np.random.default_rng(303)
    speed_lines_bg = [
        (rng.uniform(0, width), rng.uniform(18, height - 18), rng.uniform(140, 340), rng.uniform(2, 6), rng.uniform(35, 58), int(rng.integers(0, 3)))
        for _ in range(28)
    ]
    speed_lines_fg = [
        (rng.uniform(0, width), rng.uniform(14, height - 14), rng.uniform(90, 240), rng.uniform(1.5, 3.5), rng.uniform(62, 95), int(rng.integers(0, 2)))
        for _ in range(18)
    ]
    shards = [
        (rng.uniform(0, width), rng.uniform(22, height - 22), rng.uniform(5, 13), rng.uniform(14, 28), rng.uniform(-3, 3), int(rng.integers(0, 3)))
        for _ in range(16)
    ]

    halftone = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    hd = ImageDraw.Draw(halftone)
    for y in range(6, height, 10):
        for x in range(6, width, 10):
            ox = x + (5 if (y // 10) % 2 else 0)
            r = 1.4 + 1.6 * (x / width)
            hd.ellipse((ox - r, y - r, ox + r, y + r), fill=(24, 10, 18, 52))

    yy, xx = np.mgrid[0:height, 0:width]
    t_grad = np.clip((xx * 0.7 + yy * 0.6) / (width * 0.7 + height * 0.6), 0, 1)
    grad_arr = np.zeros((height, width, 4), dtype=np.uint8)
    c_a, c_b = (255, 62, 134), (118, 12, 58)
    for ch in range(3):
        grad_arr[:, :, ch] = (c_a[ch] * (1 - t_grad) + c_b[ch] * t_grad).astype(np.uint8)
    grad_arr[:, :, 3] = 255
    base_grad = Image.alpha_composite(Image.fromarray(grad_arr, "RGBA"), halftone)

    def banner_polygon(open_frac: float, wipe_left: float = 0.0, wipe_right: float = 1.0):
        slant = 34
        cy = height / 2.0
        half_h = max(2.0, (height / 2.0 - 10) * open_frac)
        y_top, y_bot = cy - half_h, cy + half_h
        x_l_top = 12 + slant + (width - 24 - slant) * wipe_left
        x_r_top = 12 + slant + (width - 24 - slant) * wipe_right
        x_l_bot = 12 + (width - 24 - slant) * wipe_left
        x_r_bot = 12 + (width - 24 - slant) * wipe_right
        return [(x_l_top, y_top), (x_r_top, y_top), (x_r_bot, y_bot), (x_l_bot, y_bot)]

    frames = []
    for i in range(frames_count):
        canvas = Image.new("RGBA", (width, height), (0, 0, 0, 0))
        if i >= 87:
            pulse = math.sin(((i - 87) / 8.0) * math.pi)
            d = ImageDraw.Draw(canvas)
            line_w = int(width * (0.25 + 0.65 * pulse))
            x0 = (width - line_w) // 2
            d.line((x0, height // 2, x0 + line_w, height // 2), fill=(255, 92, 152, int(180 * pulse)), width=3)
            d.line((x0 + 40, height // 2, x0 + line_w - 40, height // 2), fill=(255, 246, 249, int(220 * pulse)), width=1)
            frames.append(canvas)
            continue

        if i <= 6:
            t = i / 6.0
            open_f = 1.0 - (1.0 - t) ** 3
            wipe_l, wipe_r = 0.0, min(1.0, 0.25 + 0.75 * open_f)
        elif i <= 76:
            open_f, wipe_l, wipe_r = 1.0, 0.0, 1.0
        else:
            t = (i - 77) / 9.0
            ease = t * t
            open_f = max(0.04, 1.0 - 0.96 * ease)
            wipe_l, wipe_r = min(0.95, ease * 0.85), 1.0

        poly = banner_polygon(open_f, wipe_l, wipe_r)
        ImageDraw.Draw(canvas).polygon([(x + 5, y + 6) for (x, y) in poly], fill=(18, 8, 14, 215))

        inner = base_grad.copy()
        idraw = ImageDraw.Draw(inner)
        slash_shift = (i * 14) % (width + 240)
        for k in range(-1, 3):
            sx = width - slash_shift + k * 340
            idraw.polygon([(sx, 0), (sx + 58, 0), (sx - 24, height), (sx - 82, height)], fill=(255, 246, 249, 44))
            idraw.polygon([(sx + 80, 0), (sx + 98, 0), (sx + 16, height), (sx - 2, height)], fill=(255, 209, 102, 62))

        for (x0, y0, length, thick, spd, col_i) in speed_lines_bg:
            x = (x0 - i * spd) % (width + length) - length
            col = [(255, 246, 249, 130), (255, 184, 210, 145), (24, 10, 18, 120)][col_i]
            idraw.polygon([(x, y0), (x + length, y0 - thick / 2), (x + length, y0 + thick / 2)], fill=col)

        if i >= 6:
            if i <= 15:
                e_in = 1.0 - (1.0 - (i - 6) / 9.0) ** 3
                char_dx = int((1.0 - e_in) * 520)
                char_scale = 0.96 + 0.04 * e_in
                shake_y = int(math.sin(i * 2.8) * (1.0 - e_in) * 6)
                chroma = int((1.0 - e_in) * 10)
            elif i <= 76:
                t_hold = (i - 16) / 60.0
                char_dx = int(-t_hold * 26)
                char_scale = 1.0 + 0.08 * t_hold
                shake_y = int(math.sin(i * 0.45) * 1.2)
                chroma = 0
            else:
                e_out = ((i - 77) / 9.0) ** 2
                char_dx = int(-26 - e_out * 640)
                char_scale = 1.08 + 0.08 * e_out
                shake_y = 0
                chroma = int(e_out * 12)

            cw = int(610 * char_scale)
            ch = int(cw * src_raw.height / src_raw.width)
            char_img = src_raw.resize((cw, ch), Image.LANCZOS)
            if chroma > 1:
                char_img = chroma_shift(char_img, chroma)
            cx = (width - cw) // 2 + 24 + char_dx
            cy = (height - ch) // 2 + 6 + shake_y
            inner.alpha_composite(char_img, (cx, cy))

            if 34 <= i <= 48:
                gp = math.sin(((i - 34) / 14.0) * math.pi)
                glint = Image.new("RGBA", (width, height), (0, 0, 0, 0))
                gd = ImageDraw.Draw(glint)
                for frac_x in (0.458, 0.728):
                    ex = int(cx + cw * frac_x)
                    ey = int(cy + ch * 0.635)
                    rad_x, rad_y = int(56 * gp), int(18 * gp)
                    gd.polygon([(ex - rad_x, ey), (ex, ey - 3), (ex + rad_x, ey), (ex, ey + 3)], fill=(255, 246, 249, int(235 * gp)))
                    gd.polygon([(ex, ey - rad_y), (ex + 3, ey), (ex, ey + rad_y), (ex - 3, ey)], fill=(255, 209, 102, int(215 * gp)))
                    gd.ellipse((ex - 6, ey - 6, ex + 6, ey + 6), fill=(255, 255, 255, int(235 * gp)))
                inner = Image.alpha_composite(inner, glint.filter(ImageFilter.GaussianBlur(1.2)))
                inner = Image.alpha_composite(inner, glint)

        fg_draw = ImageDraw.Draw(inner)
        for (x0, y0, length, thick, spd, col_i) in speed_lines_fg:
            x = (x0 - i * spd) % (width + length) - length
            col = (255, 255, 255, 165) if col_i == 0 else (255, 209, 102, 155)
            fg_draw.line((x, y0, x + length, y0), fill=col, width=int(max(1, thick)))

        for (x0, y0, sz, spd, drift_y, col_i) in shards:
            sx = (x0 - i * spd) % (width + 40) - 20
            sy = (y0 + i * drift_y * 0.25) % height
            col = [(255, 246, 249, 210), (255, 92, 152, 220), (255, 209, 102, 220)][col_i]
            fg_draw.polygon([(sx, sy - sz), (sx + sz * 0.65, sy), (sx, sy + sz), (sx - sz * 0.65, sy)], fill=col)

        if 10 <= i <= 76:
            badge_alpha = 255 if i >= 14 else int(255 * (i - 10) / 4.0)
            fg_draw.polygon([(52, 22), (176, 22), (164, 52), (40, 52)], fill=(20, 12, 18, int(220 * badge_alpha / 255)))
            fg_draw.text((54, 28), "1 MORE!", font=f_tag, fill=(255, 209, 102, badge_alpha))
            fg_draw.polygon([(46, height - 48), (168, height - 48), (158, height - 24), (36, height - 24)], fill=(255, 246, 249, int(225 * badge_alpha / 255)))
            fg_draw.text((50, height - 44), "PERSONA!", font=f_tag, fill=(217, 30, 106, badge_alpha))

        if i in (6, 7):
            inner = Image.alpha_composite(inner, Image.new("RGBA", (width, height), (255, 246, 250, 190 if i == 7 else 115)))
        elif i == 8:
            inner = Image.alpha_composite(inner, Image.new("RGBA", (width, height), (255, 92, 152, 70)))

        mask = Image.new("L", (width, height), 0)
        ImageDraw.Draw(mask).polygon(poly, fill=255)
        clipped = Image.new("RGBA", (width, height), (0, 0, 0, 0))
        clipped.paste(inner, (0, 0), mask)
        canvas = Image.alpha_composite(canvas, clipped)

        bd = ImageDraw.Draw(canvas)
        bd.polygon(poly, outline=(255, 246, 249, 255), width=4)
        poly_in = [(poly[0][0] + 3, poly[0][1] + 4), (poly[1][0] - 3, poly[1][1] + 4), (poly[2][0] - 3, poly[2][1] - 4), (poly[3][0] + 3, poly[3][1] - 4)]
        if poly_in[2][1] > poly_in[0][1] + 4:
            bd.polygon(poly_in, outline=(20, 10, 16, 235), width=2)

        frames.append(canvas)

    os.makedirs(os.path.dirname(os.path.abspath(output_path)), exist_ok=True)
    frames[0].save(output_path, format="WEBP", save_all=True, append_images=frames[1:], duration=frame_ms, loop=0, quality=88, method=4)
    print(f"Generated {output_path} ({os.path.getsize(output_path) / 1024:.1f} KB, {len(frames)} frames @ {fps}fps)")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Build infinite Persona battle cut-in animated WebP")
    parser.add_argument("--input", required=True, help="Path to source cut-in image (PNG/TGA)")
    parser.add_argument("--output", required=True, help="Output animated WebP path")
    parser.add_argument("--width", type=int, default=852)
    parser.add_argument("--height", type=int, default=204)
    parser.add_argument("--fps", type=int, default=30)
    args = parser.parse_args()
    build_cutin_webp(args.input, args.output, args.width, args.height, args.fps)
