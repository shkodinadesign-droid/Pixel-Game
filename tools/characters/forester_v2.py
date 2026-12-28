#!/usr/bin/env python3
# Лесник v2 (12-28): рисунок автора Forester_32x56_GameMaker.zip -> art_incoming/forester_v2.
#  spr_forester_idle  — стойка лицом вниз, 2 кадра 32x56, origin (16,55); кадр 1 — моргание (ведёт obj_forester)
#  spr_forester_talk  — жесты 48x56, origin (24,55): 0 руки на ремне, 1 ладонь, 2 разводит руками, 3 касается шляпы
#  spr_forester_face  — портрет 112x112, 6 кадров: 0 спокоен, 1 смеётся, 2 задумался, 3 удивлён, 4 подмигнул, 5 касается шляпы
#  Временный spr_forester_portrait (b69) удаляется. Ходьба/другие стойки пока не нужны — лежат в art_incoming.
import os, sys, shutil, re
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', 'village'))
import gm_anim
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; ART = f'{ROOT}/art_incoming/forester_v2'
def rows(im):
    im = im.convert('RGBA'); px = im.load(); return [[px[x, y] for x in range(im.width)] for y in range(im.height)]
def strip(name, w):
    im = Image.open(f'{ART}/strips/{name}').convert('RGBA'); return [rows(im.crop((i * w, 0, i * w + w, im.height))) for i in range(im.width // w)]
gm_anim.sprite(P, 'spr_forester_idle', strip('spr_forester_idle_down_strip2.png', 32), (16, 55), (9, 49, 22, 55), 0)
gm_anim.sprite(P, 'spr_forester_talk', strip('spr_forester_talk_strip4.png', 48), (24, 55), (17, 49, 30, 55), 0)
faces = strip('spr_forester_face_strip5.png', 112) + [rows(Image.open(f'{ART}/frames/portraits/06_tips_hat.png'))]
gm_anim.sprite(P, 'spr_forester_face', faces, (0, 0), (0, 0, 111, 111), 0)
old = f'{P}/sprites/spr_forester_portrait'
if os.path.exists(old):
    shutil.rmtree(old)
    yp = f'{P}/max_farm_demo.yyp'; s = open(yp, encoding='utf-8').read()
    s = re.sub(r'\n\s*\{"id":\{"name":"spr_forester_portrait","path":"sprites/spr_forester_portrait/spr_forester_portrait.yy",\},\},', '', s)
    open(yp, 'w', encoding='utf-8').write(s)
print('лесник v2: idle, talk, face')
