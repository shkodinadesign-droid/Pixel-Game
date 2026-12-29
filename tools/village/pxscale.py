# Уменьшение пиксель-арта в нецелое число раз: усреднение (box) по premultiplied RGBA,
# затем каждый пиксель — ближайший цвет из палитры исходника, альфа по порогу.
from PIL import Image
import numpy as np
def scale(im, s, w=None, h=None):
    im = im.convert('RGBA'); a = np.asarray(im).astype(np.float32)
    W = w or max(1, round(im.width * s)); H = h or max(1, round(im.height * s))
    pm = a.copy(); pm[..., :3] *= pm[..., 3:4] / 255
    r = np.asarray(Image.fromarray(pm.astype(np.uint8), 'RGBA').resize((W, H), Image.BOX)).astype(np.float32)
    al = r[..., 3]; rgb = np.where(al[..., None] > 0, r[..., :3] * 255 / np.maximum(al[..., None], 1), 0)
    op = a[..., 3] > 127
    pal = np.unique(a[op][:, :3].astype(np.int32), axis=0).astype(np.float32) if op.any() else np.zeros((1, 3), np.float32)
    flat = rgb.reshape(-1, 3); out = np.empty_like(flat)
    for i in range(0, len(flat), 4096):
        d = ((flat[i:i+4096, None, :] - pal[None]) ** 2).sum(-1); out[i:i+4096] = pal[d.argmin(1)]
    res = np.zeros((H, W, 4), np.uint8); res[..., :3] = out.reshape(H, W, 3); res[..., 3] = np.where(al > 110, 255, 0)
    # полупрозрачные слои (свет, тени) — альфу не порогуем
    if ((a[..., 3] > 0) & (a[..., 3] < 255)).mean() > 0.05:
        res[..., :3] = np.clip(rgb, 0, 255); res[..., 3] = np.clip(al, 0, 255)
    return Image.fromarray(res, 'RGBA')
