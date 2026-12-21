# -*- coding: utf-8 -*-
"""앱 클립 카드 그림 1800x1200 — 앱 아이콘의 분홍 노을과 노란 말풍선. 주접 한마디가 가고(큰 말풍선) 돌아온다(작은 말풍선).
제목 · 부제는 iOS 가 카드 아래에 그린다. 글자는 넣지 않는다."""
from pathlib import Path
from PIL import Image, ImageDraw

S, W, H = 2, 1800, 1200
TOP_LEFT, BOTTOM_RIGHT = (255, 164, 122), (240, 62, 112)
grad = Image.new("RGB", (W * S, H * S))
px = grad.load()
for y in range(H * S):
    for x in range(0, W * S, 4):
        t = (x / (W * S) * 0.6 + y / (H * S) * 0.4)
        c = tuple(round(a + (b - a) * t) for a, b in zip(TOP_LEFT, BOTTOM_RIGHT))
        for dx in range(4):
            if x + dx < W * S:
                px[x + dx, y] = c
card = grad.convert("RGBA")
YELLOW, PLUM, HEART, TONGUE = (255, 214, 64), (126, 31, 64), (240, 70, 110), (255, 104, 136)


def box(*v):
    return [round(x * S) for x in v]


def bubble(x, y, w, h, alpha, tail_left=True, face=False):
    layer = Image.new("RGBA", card.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    fill = YELLOW + (alpha,)
    d.rounded_rectangle(box(x, y, x + w, y + h), radius=h * 0.28 * S, fill=fill)
    if tail_left:
        tail = [(x + w * 0.2, y + h - 4), (x + w * 0.42, y + h - 4), (x + w * 0.18, y + h + h * 0.3)]
    else:
        tail = [(x + w * 0.8, y + h - 4), (x + w * 0.58, y + h - 4), (x + w * 0.82, y + h + h * 0.3)]
    d.polygon([(a * S, b * S) for a, b in tail], fill=fill)
    if face:
        # 하트 눈 · 윙크 · 웃는 입 (아이콘과 같은 얼굴)
        hx, hy, r = x + w * 0.3, y + h * 0.36, h * 0.075
        d.ellipse(box(hx - 2 * r, hy - r, hx, hy + r), fill=HEART)
        d.ellipse(box(hx, hy - r, hx + 2 * r, hy + r), fill=HEART)
        d.polygon([(a * S, b * S) for a, b in [(hx - 2 * r + 2, hy + r * 0.3), (hx + 2 * r - 2, hy + r * 0.3), (hx, hy + r * 2.4)]], fill=HEART)
        wx, wy = x + w * 0.7, y + h * 0.38
        d.line([(wx + r * 1.4) * S, (wy - r) * S, (wx - r) * S, wy * S, (wx + r * 1.4) * S, (wy + r) * S], fill=(70, 52, 80), width=round(r * 0.55 * S), joint="curve")
        mx, my, mw = x + w * 0.5, y + h * 0.58, w * 0.34
        d.chord(box(mx - mw / 2, my - mw * 0.32, mx + mw / 2, my + mw * 0.42), 0, 180, fill=PLUM)
        d.ellipse(box(mx - mw * 0.2, my + mw * 0.12, mx + mw * 0.2, my + mw * 0.36), fill=TONGUE)
    card.alpha_composite(layer)


def sparkle(cx, cy, r, alpha=255):
    layer = Image.new("RGBA", card.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    k = r * 0.22
    pts = [(cx, cy - r), (cx + k, cy - k), (cx + r, cy), (cx + k, cy + k), (cx, cy + r), (cx - k, cy + k), (cx - r, cy), (cx - k, cy - k)]
    d.polygon([(a * S, b * S) for a, b in pts], fill=(255, 255, 255, alpha))
    card.alpha_composite(layer)


bubble(1060, 250, 470, 300, 120, tail_left=False)          # 돌려준 주접
bubble(330, 420, 760, 470, 255, tail_left=True, face=True)  # 보낸 주접
sparkle(1450, 760, 70)
sparkle(1570, 880, 38, 220)
sparkle(300, 250, 48, 230)
card.convert("RGB").resize((W, H), Image.LANCZOS).save(Path(__file__).with_name("card.png"))
