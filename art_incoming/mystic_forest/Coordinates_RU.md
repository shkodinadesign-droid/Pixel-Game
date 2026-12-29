# Тайный лес · координаты GameMaker

[Перейти в ТЗ](Claude_Mystic_Forest_RU.md) · [Карта](preview/Map.html) · [Квест](Quest_RU.md) · [Данные JSON](placement.json)

Рум rm_mystic_forest · 2688 × 1536 px. Начало слева вверху. X вправо, Y вниз. X и Y задают положение origin. L и T обозначают угол рисунка после масштабирования. Размер поля указан в пикселях. У отражённых предметов SX отрицателен. Знак глубины оставь как в таблице.

## Зоны квеста

| ID | Что видно | Центр рисунка | Центр E | Радиус |
|---|---|---|---|---|
| Q1 | Фитиль | 362, 1185 | 362, 1232 | 40 |
| Q2 | Лунка | 1566, 1268 | 1566, 1328 | 40 |
| Q3 | Отражение | 1368, 1120 | 1368, 1343 | 40 |
| Q4 | Пень | 2335, 563 | 2335, 644 | 40 |

Q3 доступна только при Y ног ≥ 1316. Q4 уступает приоритет сцене у руны.

## art/new

| PNG | Название | Холст | Origin | Размещения |
|---|---|---|---|---|
| [spr_mfqwood_moth](art/new/spr_mfqwood_moth.png) | Фитиль | 61 × 50 | 30, 49 | 1 |
| [spr_mfqwood_otter](art/new/spr_mfqwood_otter.png) | Лунка | 44 × 56 | 22, 55 | 1 |
| [spr_mfqwood_stump](art/new/spr_mfqwood_stump.png) | Пень с тайником | 136 × 120 | 68, 119 | 1 |
| [spr_mfqwood_moon](art/new/spr_mfqwood_moon.png) | Лунный камень | 116 × 100 | 58, 99 | 1 |
| [spr_mfqwood_boat](art/new/spr_mfqwood_boat.png) | Лодка с фонарём | 94 × 78 | 47, 77 | 1 |
| [spr_mfqwood_arch](art/new/spr_mfqwood_arch.png) | Арка с подвеской | 208 × 189 | 104, 188 | 1 |
| [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | Фонарь | 64 × 89 | 32, 88 | 10 |
| [spr_mfqwood_willow](art/new/spr_mfqwood_willow.png) | Ива | 145 × 135 | 72, 134 | 7 |
| [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | Коряга с мхом | 144 × 134 | 72, 133 | 8 |
| [spr_mfqwood_hollow](art/new/spr_mfqwood_hollow.png) | Дерево с дуплом | 107 × 117 | 53, 116 | 5 |
| [spr_mfqwood_chimes](art/new/spr_mfqwood_chimes.png) | Колокольчики | 60 × 70 | 30, 69 | 2 |
| [spr_mfqwood_fall](art/new/spr_mfqwood_fall.png) | Замшелое бревно | 107 × 65 | 53, 64 | 5 |
| [spr_mfqwood_pillar](art/new/spr_mfqwood_pillar.png) | Колонна | 63 × 90 | 31, 89 | 4 |
| [spr_mfqwood_quartz](art/new/spr_mfqwood_quartz.png) | Кристаллы | 54 × 50 | 27, 49 | 5 |
| [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | Цветущий куст | 59 × 41 | 29, 40 | 18 |
| [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | Кувшинка | 46 × 28 | 23, 27 | 8 |
| [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | Светящиеся грибы | 39 × 42 | 19, 41 | 19 |
| [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | Папоротник | 46 × 39 | 23, 38 | 43 |

## art/quest

| PNG | Название | Холст | Origin | Размещения |
|---|---|---|---|---|
| [spr_mfqwood_key](art/quest/spr_mfqwood_key.png) | Ключ Лунки | 32 × 32 | 0, 0 | по событию |
| [spr_mfqwood_recipe](art/quest/spr_mfqwood_recipe.png) | Страничка Сони | 32 × 32 | 0, 0 | по событию |
| [spr_mfqwood_bun](art/quest/spr_mfqwood_bun.png) | Лунная булочка | 32 × 32 | 0, 0 | по событию |

## art/ground

| PNG | Название | Холст | Origin | Размещения |
|---|---|---|---|---|
| [spr_mfqwood_floor_west](art/ground/spr_mfqwood_floor_west.png) | Тропы, берег, трава и вода · запад | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_floor_east](art/ground/spr_mfqwood_floor_east.png) | Тропы, берег, трава и вода · восток | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_shadow_west](art/ground/spr_mfqwood_shadow_west.png) | Тени неподвижных объектов · запад | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_shadow_east](art/ground/spr_mfqwood_shadow_east.png) | Тени неподвижных объектов · восток | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_thicket_west](art/ground/spr_mfqwood_thicket_west.png) | Дальние силуэты · запад | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_thicket_east](art/ground/spr_mfqwood_thicket_east.png) | Дальние силуэты · восток | 1344 × 1536 | 0, 0 | 1 |

## art/fx

| PNG | Название | Холст | Origin | Размещения |
|---|---|---|---|---|
| [spr_mfqwood_reflection](art/fx/spr_mfqwood_reflection.png) | Отражение пня | 272 × 164 | 0, 0 | 1 |
| [spr_mfqwood_dusk_west](art/fx/spr_mfqwood_dusk_west.png) | Сумерки · запад | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_dusk_east](art/fx/spr_mfqwood_dusk_east.png) | Сумерки · восток | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_rays_west](art/fx/spr_mfqwood_rays_west.png) | Свет между кронами · запад | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_rays_east](art/fx/spr_mfqwood_rays_east.png) | Свет между кронами · восток | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_glints_west](art/fx/spr_mfqwood_glints_west.png) | Мерцание на воде и в лесу · запад | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_glints_east](art/fx/spr_mfqwood_glints_east.png) | Мерцание на воде и в лесу · восток | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_frame_west](art/fx/spr_mfqwood_frame_west.png) | Ветви у краёв · запад | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_frame_east](art/fx/spr_mfqwood_frame_east.png) | Ветви у краёв · восток | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_eyes_west](art/fx/spr_mfqwood_eyes_west.png) | Глаза в чаще · запад | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_eyes_east](art/fx/spr_mfqwood_eyes_east.png) | Глаза в чаще · восток | 1344 × 1536 | 0, 0 | 1 |
| [spr_mfqwood_halo_soft](art/fx/spr_mfqwood_halo_soft.png) | Свет у фонарей | 257 × 257 | 128, 128 | по событию |
| [spr_mfqwood_halo](art/fx/spr_mfqwood_halo.png) | Локальный свет | 257 × 257 | 128, 128 | по событию |
| [spr_mfqwood_foot_max](art/fx/spr_mfqwood_foot_max.png) | Тень Макс | 40 × 12 | 20, 6 | по событию |
| [spr_mfqwood_foot_hedgehog](art/fx/spr_mfqwood_foot_hedgehog.png) | Тень ежа | 40 × 12 | 20, 6 | по событию |

## references/existing · уже в проекте

| PNG | Название | Холст | Origin | Размещения |
|---|---|---|---|---|
| [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | Сухое дерево | 128 × 128 | 64, 128 | 8 |
| [spr_mf_bush](references/existing/spr_mf_bush.png) | Куст | 48 × 48 | 24, 48 | 14 |
| [spr_mf_log](references/existing/spr_mf_log.png) | Бревно | 67 × 45 | 33, 45 | 3 |
| [spr_mf_berries](references/existing/spr_mf_berries.png) | Ягоды | 48 × 48 | 24, 48 | 7 |

## Земля и свет

Верхние слои перечислены в порядке вызовов Draw End контроллера. Между лучами и искрами рисуются локальные источники света.

| Спрайт | X | Y | Событие | Depth | Смешивание |
|---|---|---|---|---|---|
| [spr_mfqwood_floor_west](art/ground/spr_mfqwood_floor_west.png) | 0 | 0 | instance | 465 | normal |
| [spr_mfqwood_floor_east](art/ground/spr_mfqwood_floor_east.png) | 1344 | 0 | instance | 465 | normal |
| [spr_mfqwood_shadow_west](art/ground/spr_mfqwood_shadow_west.png) | 0 | 0 | instance | 460 | normal |
| [spr_mfqwood_shadow_east](art/ground/spr_mfqwood_shadow_east.png) | 1344 | 0 | instance | 460 | normal |
| [spr_mfqwood_reflection](art/fx/spr_mfqwood_reflection.png) | 1232 | 1037 | instance | 455 | normal |
| [spr_mfqwood_thicket_west](art/ground/spr_mfqwood_thicket_west.png) | 0 | 0 | instance | 450 | normal |
| [spr_mfqwood_thicket_east](art/ground/spr_mfqwood_thicket_east.png) | 1344 | 0 | instance | 450 | normal |
| [spr_mfqwood_dusk_west](art/fx/spr_mfqwood_dusk_west.png) | 0 | 0 | Draw End | 430 | normal |
| [spr_mfqwood_dusk_east](art/fx/spr_mfqwood_dusk_east.png) | 1344 | 0 | Draw End | 430 | normal |
| [spr_mfqwood_rays_west](art/fx/spr_mfqwood_rays_west.png) | 0 | 0 | Draw End | 430 | add |
| [spr_mfqwood_rays_east](art/fx/spr_mfqwood_rays_east.png) | 1344 | 0 | Draw End | 430 | add |
| [spr_mfqwood_glints_west](art/fx/spr_mfqwood_glints_west.png) | 0 | 0 | Draw End | 430 | add |
| [spr_mfqwood_glints_east](art/fx/spr_mfqwood_glints_east.png) | 1344 | 0 | Draw End | 430 | add |
| [spr_mfqwood_frame_west](art/fx/spr_mfqwood_frame_west.png) | 0 | 0 | Draw End | 430 | normal |
| [spr_mfqwood_frame_east](art/fx/spr_mfqwood_frame_east.png) | 1344 | 0 | Draw End | 430 | normal |
| [spr_mfqwood_eyes_west](art/fx/spr_mfqwood_eyes_west.png) | 0 | 0 | Draw End | 430 | add |
| [spr_mfqwood_eyes_east](art/fx/spr_mfqwood_eyes_east.png) | 1344 | 0 | Draw End | 430 | add |

## Расстановка M001–M172

| ID | PNG | X | Y | SX | SY | Depth | L | T | Размер |
|---|---|---|---|---|---|---|---|---|---|
| M001 | [spr_mfqwood_moth](art/new/spr_mfqwood_moth.png) | 362 | 1210 | 1 | 1 | -1210 | 332 | 1161 | 61 × 50 |
| M002 | [spr_mfqwood_otter](art/new/spr_mfqwood_otter.png) | 1566 | 1296 | 1 | 1 | -1296 | 1544 | 1241 | 44 × 56 |
| M003 | [spr_mfqwood_stump](art/new/spr_mfqwood_stump.png) | 2335 | 623 | 1 | 1 | -623 | 2267 | 504 | 136 × 120 |
| M004 | [spr_mfqwood_moon](art/new/spr_mfqwood_moon.png) | 354 | 1124 | 1 | 1 | -1124 | 296 | 1025 | 116 × 100 |
| M005 | [spr_mfqwood_boat](art/new/spr_mfqwood_boat.png) | 1092 | 1189 | 1 | 1 | -1189 | 1045 | 1112 | 94 × 78 |
| M006 | [spr_mfqwood_arch](art/new/spr_mfqwood_arch.png) | 1954 | 974 | 1.26 | 1.26 | -974 | 1823 | 737 | 262 × 238 |
| M007 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 101 | 422 | 1 | 1 | -422 | 69 | 334 | 64 × 89 |
| M008 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 409 | 625 | -1 | 1 | -625 | 377 | 537 | 64 × 89 |
| M009 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 919 | 510 | -1 | 1 | -510 | 887 | 422 | 64 × 89 |
| M010 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 622 | 885 | 1 | 1 | -885 | 590 | 797 | 64 × 89 |
| M011 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 1039 | 642 | -1 | 1 | -642 | 1007 | 554 | 64 × 89 |
| M012 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 99 | 1036 | 1 | 1 | -1036 | 67 | 948 | 64 × 89 |
| M013 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 628 | 1287 | -1 | 1 | -1287 | 596 | 1199 | 64 × 89 |
| M014 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 1490 | 545 | 1 | 1 | -545 | 1458 | 457 | 64 × 89 |
| M015 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 2136 | 1027 | -1 | 1 | -1027 | 2104 | 939 | 64 × 89 |
| M016 | [spr_mfqwood_lamp](art/new/spr_mfqwood_lamp.png) | 2472 | 871 | 1 | 1 | -871 | 2440 | 783 | 64 × 89 |
| M017 | [spr_mfqwood_willow](art/new/spr_mfqwood_willow.png) | 104 | 295 | 1 | 1 | -295 | 32 | 161 | 145 × 135 |
| M018 | [spr_mfqwood_willow](art/new/spr_mfqwood_willow.png) | 595 | 360 | 1 | 1 | -360 | 523 | 226 | 145 × 135 |
| M019 | [spr_mfqwood_willow](art/new/spr_mfqwood_willow.png) | 679 | 743 | 1 | 1 | -743 | 607 | 609 | 145 × 135 |
| M020 | [spr_mfqwood_willow](art/new/spr_mfqwood_willow.png) | 1068 | 1044 | 1 | 1 | -1044 | 996 | 910 | 145 × 135 |
| M021 | [spr_mfqwood_willow](art/new/spr_mfqwood_willow.png) | 2123 | 679 | -1 | 1 | -679 | 2050 | 545 | 145 × 135 |
| M022 | [spr_mfqwood_willow](art/new/spr_mfqwood_willow.png) | 2364 | 1268 | 1 | 1 | -1268 | 2292 | 1134 | 145 × 135 |
| M023 | [spr_mfqwood_willow](art/new/spr_mfqwood_willow.png) | 59 | 1376 | -1 | 1 | -1376 | -14 | 1242 | 145 × 135 |
| M024 | [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | 812 | 798 | 1 | 1 | -798 | 740 | 665 | 144 × 134 |
| M025 | [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | 1063 | 309 | -1 | 1 | -309 | 991 | 176 | 144 × 134 |
| M026 | [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | 1331 | 128 | 1 | 1 | -128 | 1259 | -5 | 144 × 134 |
| M027 | [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | 1755 | 226 | -1 | 1 | -226 | 1683 | 93 | 144 × 134 |
| M028 | [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | 2064 | 330 | 1 | 1 | -330 | 1992 | 197 | 144 × 134 |
| M029 | [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | 2562 | 387 | -1 | 1 | -387 | 2490 | 254 | 144 × 134 |
| M030 | [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | 2294 | 1440 | 1 | 1 | -1440 | 2222 | 1307 | 144 × 134 |
| M031 | [spr_mfqwood_crook](art/new/spr_mfqwood_crook.png) | 796 | 1498 | -1 | 1 | -1498 | 724 | 1365 | 144 × 134 |
| M032 | [spr_mfqwood_hollow](art/new/spr_mfqwood_hollow.png) | 348 | 145 | 1 | 1 | -145 | 295 | 29 | 107 × 117 |
| M033 | [spr_mfqwood_hollow](art/new/spr_mfqwood_hollow.png) | 949 | 742 | 1 | 1 | -742 | 896 | 626 | 107 × 117 |
| M034 | [spr_mfqwood_hollow](art/new/spr_mfqwood_hollow.png) | 1518 | 853 | -1 | 1 | -853 | 1464 | 737 | 107 × 117 |
| M035 | [spr_mfqwood_hollow](art/new/spr_mfqwood_hollow.png) | 2454 | 1116 | -1 | 1 | -1116 | 2400 | 1000 | 107 × 117 |
| M036 | [spr_mfqwood_hollow](art/new/spr_mfqwood_hollow.png) | 1779 | 1512 | 1 | 1 | -1512 | 1726 | 1396 | 107 × 117 |
| M037 | [spr_mfqwood_chimes](art/new/spr_mfqwood_chimes.png) | 455 | 318 | 1 | 1 | -318 | 425 | 249 | 60 × 70 |
| M038 | [spr_mfqwood_chimes](art/new/spr_mfqwood_chimes.png) | 469 | 1278 | -1 | 1 | -1278 | 439 | 1209 | 60 × 70 |
| M039 | [spr_mfqwood_fall](art/new/spr_mfqwood_fall.png) | 414 | 810 | -1 | 1 | -810 | 360 | 746 | 107 × 65 |
| M040 | [spr_mfqwood_fall](art/new/spr_mfqwood_fall.png) | 805 | 658 | -1 | 1 | -658 | 751 | 594 | 107 × 65 |
| M041 | [spr_mfqwood_fall](art/new/spr_mfqwood_fall.png) | 1793 | 710 | -1 | 1 | -710 | 1739 | 646 | 107 × 65 |
| M042 | [spr_mfqwood_fall](art/new/spr_mfqwood_fall.png) | 2450 | 1362 | 1 | 1 | -1362 | 2397 | 1298 | 107 × 65 |
| M043 | [spr_mfqwood_fall](art/new/spr_mfqwood_fall.png) | 371 | 1398 | -1 | 1 | -1398 | 317 | 1334 | 107 × 65 |
| M044 | [spr_mfqwood_pillar](art/new/spr_mfqwood_pillar.png) | 1334 | 409 | 1 | 1 | -409 | 1303 | 320 | 63 × 90 |
| M045 | [spr_mfqwood_pillar](art/new/spr_mfqwood_pillar.png) | 1661 | 394 | -1 | 1 | -394 | 1629 | 305 | 63 × 90 |
| M046 | [spr_mfqwood_pillar](art/new/spr_mfqwood_pillar.png) | 55 | 1242 | 1 | 1 | -1242 | 24 | 1153 | 63 × 90 |
| M047 | [spr_mfqwood_pillar](art/new/spr_mfqwood_pillar.png) | 2130 | 1360 | -1 | 1 | -1360 | 2098 | 1271 | 63 × 90 |
| M048 | [spr_mfqwood_quartz](art/new/spr_mfqwood_quartz.png) | 1342 | 305 | 1 | 1 | -305 | 1315 | 256 | 54 × 50 |
| M049 | [spr_mfqwood_quartz](art/new/spr_mfqwood_quartz.png) | 1601 | 290 | -1 | 1 | -290 | 1574 | 241 | 54 × 50 |
| M050 | [spr_mfqwood_quartz](art/new/spr_mfqwood_quartz.png) | 1658 | 535 | 1 | 1 | -535 | 1631 | 486 | 54 × 50 |
| M051 | [spr_mfqwood_quartz](art/new/spr_mfqwood_quartz.png) | 1612 | 790 | -1 | 1 | -790 | 1585 | 741 | 54 × 50 |
| M052 | [spr_mfqwood_quartz](art/new/spr_mfqwood_quartz.png) | 830 | 867 | -1 | 1 | -867 | 803 | 818 | 54 × 50 |
| M053 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 420 | 400 | 1 | 1 | -400 | 391 | 360 | 59 × 41 |
| M054 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 559 | 377 | 1 | 1 | -377 | 530 | 337 | 59 × 41 |
| M055 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 729 | 440 | 1 | 1 | -440 | 700 | 400 | 59 × 41 |
| M056 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 870 | 444 | 1 | 1 | -444 | 841 | 404 | 59 × 41 |
| M057 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 461 | 737 | 1 | 1 | -737 | 432 | 697 | 59 × 41 |
| M058 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 297 | 1139 | 1 | 1 | -1139 | 268 | 1099 | 59 × 41 |
| M059 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 136 | 1286 | 1 | 1 | -1286 | 107 | 1246 | 59 × 41 |
| M060 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 461 | 1146 | 1 | 1 | -1146 | 432 | 1106 | 59 × 41 |
| M061 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 430 | 1341 | 1 | 1 | -1341 | 401 | 1301 | 59 × 41 |
| M062 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 848 | 1080 | 1 | 1 | -1080 | 819 | 1040 | 59 × 41 |
| M063 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 1208 | 890 | 1 | 1 | -890 | 1179 | 850 | 59 × 41 |
| M064 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 1691 | 966 | 1 | 1 | -966 | 1662 | 926 | 59 × 41 |
| M065 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 2269 | 637 | 1 | 1 | -637 | 2240 | 597 | 59 × 41 |
| M066 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 2394 | 640 | 1 | 1 | -640 | 2365 | 600 | 59 × 41 |
| M067 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 2452 | 712 | 1 | 1 | -712 | 2423 | 672 | 59 × 41 |
| M068 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 2562 | 923 | 1 | 1 | -923 | 2533 | 883 | 59 × 41 |
| M069 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 2472 | 1067 | 1 | 1 | -1067 | 2443 | 1027 | 59 × 41 |
| M070 | [spr_mfqwood_blossom](art/new/spr_mfqwood_blossom.png) | 2032 | 1011 | 1 | 1 | -1011 | 2003 | 971 | 59 × 41 |
| M071 | [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | 981 | 1162 | 1 | 1 | -1162 | 958 | 1135 | 46 × 28 |
| M072 | [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | 1147 | 1122 | 1 | 1 | -1122 | 1124 | 1095 | 46 × 28 |
| M073 | [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | 1036 | 1230 | -0.66 | 0.66 | -1230 | 1021 | 1212 | 30 × 18 |
| M074 | [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | 1275 | 1209 | 1 | 1 | -1209 | 1252 | 1182 | 46 × 28 |
| M075 | [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | 1232 | 1226 | -0.62 | 0.62 | -1226 | 1217 | 1209 | 29 × 17 |
| M076 | [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | 1547 | 1037 | 1 | 1 | -1037 | 1524 | 1010 | 46 × 28 |
| M077 | [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | 1739 | 1145 | -0.85 | 0.85 | -1145 | 1720 | 1122 | 39 × 24 |
| M078 | [spr_mfqwood_lily](art/new/spr_mfqwood_lily.png) | 1477 | 1242 | -0.72 | 0.72 | -1242 | 1461 | 1223 | 33 × 20 |
| M079 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 285 | 288 | 1 | 1 | -288 | 266 | 247 | 39 × 42 |
| M080 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 683 | 315 | 1 | 1 | -315 | 664 | 274 | 39 × 42 |
| M081 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 988 | 407 | -1 | 1 | -407 | 968 | 366 | 39 × 42 |
| M082 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 892 | 761 | 1 | 1 | -761 | 873 | 720 | 39 × 42 |
| M083 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 304 | 682 | 1 | 1 | -682 | 285 | 641 | 39 × 42 |
| M084 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 428 | 1111 | 1 | 1 | -1111 | 409 | 1070 | 39 × 42 |
| M085 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 624 | 1198 | 1 | 1 | -1198 | 605 | 1157 | 39 × 42 |
| M086 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 793 | 1148 | 1 | 1 | -1148 | 774 | 1107 | 39 × 42 |
| M087 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 947 | 892 | 1 | 1 | -892 | 928 | 851 | 39 × 42 |
| M088 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 1491 | 734 | 1 | 1 | -734 | 1472 | 693 | 39 × 42 |
| M089 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 1354 | 860 | 1 | 1 | -860 | 1335 | 819 | 39 × 42 |
| M090 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 1697 | 928 | 1 | 1 | -928 | 1678 | 887 | 39 × 42 |
| M091 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 2234 | 702 | 1 | 1 | -702 | 2215 | 661 | 39 × 42 |
| M092 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 2474 | 651 | 1 | 1 | -651 | 2455 | 610 | 39 × 42 |
| M093 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 2263 | 1160 | 1 | 1 | -1160 | 2244 | 1119 | 39 × 42 |
| M094 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 2092 | 1263 | 1 | 1 | -1263 | 2073 | 1222 | 39 × 42 |
| M095 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 1104 | 1526 | 1 | 1 | -1526 | 1085 | 1485 | 39 × 42 |
| M096 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 1410 | 1498 | 1 | 1 | -1498 | 1391 | 1457 | 39 × 42 |
| M097 | [spr_mfqwood_caps](art/new/spr_mfqwood_caps.png) | 2147 | 476 | 1 | 1 | -476 | 2128 | 435 | 39 × 42 |
| M098 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 170 | 181 | 1 | 1 | -181 | 147 | 143 | 46 × 39 |
| M099 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 441 | 299 | -1 | 1 | -299 | 418 | 261 | 46 × 39 |
| M100 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 627 | 435 | 1 | 1 | -435 | 604 | 397 | 46 × 39 |
| M101 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 737 | 321 | 1 | 1 | -321 | 714 | 283 | 46 × 39 |
| M102 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 908 | 320 | -1 | 1 | -320 | 885 | 282 | 46 × 39 |
| M103 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 837 | 173 | 1 | 1 | -173 | 814 | 135 | 46 × 39 |
| M104 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1018 | 513 | 1 | 1 | -513 | 995 | 475 | 46 × 39 |
| M105 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 677 | 629 | 1 | 1 | -629 | 654 | 591 | 46 × 39 |
| M106 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 421 | 866 | 1 | 1 | -866 | 398 | 828 | 46 × 39 |
| M107 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 294 | 622 | 1 | 1 | -622 | 271 | 584 | 46 × 39 |
| M108 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 257 | 875 | 1 | 1 | -875 | 234 | 837 | 46 × 39 |
| M109 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 129 | 831 | 1 | 1 | -831 | 106 | 793 | 46 × 39 |
| M110 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 30 | 1029 | 1 | 1 | -1029 | 7 | 991 | 46 × 39 |
| M111 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 128 | 1106 | -1 | 1 | -1106 | 105 | 1068 | 46 × 39 |
| M112 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 314 | 1321 | 1 | 1 | -1321 | 291 | 1283 | 46 × 39 |
| M113 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 358 | 1374 | 1 | 1 | -1374 | 335 | 1336 | 46 × 39 |
| M114 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 808 | 1108 | 1 | 1 | -1108 | 785 | 1070 | 46 × 39 |
| M115 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1004 | 1092 | 1 | 1 | -1092 | 981 | 1054 | 46 × 39 |
| M116 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1031 | 997 | 1 | 1 | -997 | 1008 | 959 | 46 × 39 |
| M117 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1302 | 987 | 1 | 1 | -987 | 1279 | 949 | 46 × 39 |
| M118 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1624 | 933 | 1 | 1 | -933 | 1601 | 895 | 46 × 39 |
| M119 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1760 | 1302 | 1 | 1 | -1302 | 1737 | 1264 | 46 × 39 |
| M120 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1771 | 863 | 1 | 1 | -863 | 1748 | 825 | 46 × 39 |
| M121 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1170 | 408 | 1 | 1 | -408 | 1147 | 370 | 46 × 39 |
| M122 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1238 | 259 | 1 | 1 | -259 | 1215 | 221 | 46 × 39 |
| M123 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1423 | 324 | -1 | 1 | -324 | 1400 | 286 | 46 × 39 |
| M124 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1571 | 343 | 1 | 1 | -343 | 1548 | 305 | 46 × 39 |
| M125 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1690 | 319 | 1 | 1 | -319 | 1667 | 281 | 46 × 39 |
| M126 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1681 | 525 | -1 | 1 | -525 | 1658 | 487 | 46 × 39 |
| M127 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1934 | 535 | 1 | 1 | -535 | 1911 | 497 | 46 × 39 |
| M128 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2072 | 443 | 1 | 1 | -443 | 2049 | 405 | 46 × 39 |
| M129 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2524 | 569 | 1 | 1 | -569 | 2501 | 531 | 46 × 39 |
| M130 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2478 | 966 | 1 | 1 | -966 | 2455 | 928 | 46 × 39 |
| M131 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2220 | 970 | 1 | 1 | -970 | 2197 | 932 | 46 × 39 |
| M132 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2084 | 919 | 1 | 1 | -919 | 2061 | 881 | 46 × 39 |
| M133 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2104 | 722 | 1 | 1 | -722 | 2081 | 684 | 46 × 39 |
| M134 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2500 | 1154 | 1 | 1 | -1154 | 2477 | 1116 | 46 × 39 |
| M135 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2294 | 1227 | 1 | 1 | -1227 | 2271 | 1189 | 46 × 39 |
| M136 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 2538 | 1310 | 1 | 1 | -1310 | 2515 | 1272 | 46 × 39 |
| M137 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1981 | 1387 | 1 | 1 | -1387 | 1958 | 1349 | 46 × 39 |
| M138 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1575 | 1510 | 1 | 1 | -1510 | 1552 | 1472 | 46 × 39 |
| M139 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 1291 | 1470 | 1 | 1 | -1470 | 1268 | 1432 | 46 × 39 |
| M140 | [spr_mfqwood_fern](art/new/spr_mfqwood_fern.png) | 781 | 1478 | 1 | 1 | -1478 | 758 | 1440 | 46 × 39 |
| M141 | [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | 1794 | 433 | 1.1 | 1.1 | -432 | 1724 | 292 | 141 × 141 |
| M142 | [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | 852 | 729 | 1.28 | 1.28 | -728 | 770 | 565 | 164 × 164 |
| M143 | [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | 2260 | 332 | 1.1 | 1.1 | -331 | 2190 | 191 | 141 × 141 |
| M144 | [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | 2179 | 1340 | -1.12 | 1.12 | -1339 | 2108 | 1197 | 143 × 143 |
| M145 | [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | 129 | 727 | -1 | 1 | -726 | 65 | 599 | 128 × 128 |
| M146 | [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | 1186 | 1506 | 1 | 1 | -1505 | 1122 | 1378 | 128 × 128 |
| M147 | [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | 2598 | 1401 | -1.2 | 1.2 | -1400 | 2521 | 1247 | 154 × 154 |
| M148 | [spr_mf_bare_b](references/existing/spr_mf_bare_b.png) | 786 | 221 | -1 | 1 | -220 | 722 | 93 | 128 × 128 |
| M149 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 162 | 246 | 1 | 1 | -245 | 138 | 198 | 48 × 48 |
| M150 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 894 | 235 | 1 | 1 | -234 | 870 | 187 | 48 × 48 |
| M151 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 1802 | 345 | 1 | 1 | -344 | 1778 | 297 | 48 × 48 |
| M152 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 2115 | 853 | 1 | 1 | -852 | 2091 | 805 | 48 × 48 |
| M153 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 753 | 834 | 1 | 1 | -833 | 729 | 786 | 48 × 48 |
| M154 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 1276 | 687 | 1 | 1 | -686 | 1252 | 639 | 48 × 48 |
| M155 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 1705 | 808 | 1 | 1 | -807 | 1681 | 760 | 48 × 48 |
| M156 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 2213 | 233 | 1 | 1 | -232 | 2189 | 185 | 48 × 48 |
| M157 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 2543 | 1185 | 1 | 1 | -1184 | 2519 | 1137 | 48 × 48 |
| M158 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 340 | 1327 | 1 | 1 | -1326 | 316 | 1279 | 48 × 48 |
| M159 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 1176 | 193 | 1 | 1 | -192 | 1152 | 145 | 48 × 48 |
| M160 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 86 | 977 | 1 | 1 | -976 | 62 | 929 | 48 × 48 |
| M161 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 1636 | 1512 | 1 | 1 | -1511 | 1612 | 1464 | 48 × 48 |
| M162 | [spr_mf_bush](references/existing/spr_mf_bush.png) | 1944 | 497 | 1 | 1 | -496 | 1920 | 449 | 48 × 48 |
| M163 | [spr_mf_log](references/existing/spr_mf_log.png) | 117 | 1270 | 1 | 1 | -1269 | 84 | 1225 | 67 × 45 |
| M164 | [spr_mf_log](references/existing/spr_mf_log.png) | 943 | 352 | -1 | 1 | -351 | 909 | 307 | 67 × 45 |
| M165 | [spr_mf_log](references/existing/spr_mf_log.png) | 2275 | 1288 | -1 | 1 | -1287 | 2241 | 1243 | 67 × 45 |
| M166 | [spr_mf_berries](references/existing/spr_mf_berries.png) | 437 | 354 | 1 | 1 | -353 | 413 | 306 | 48 × 48 |
| M167 | [spr_mf_berries](references/existing/spr_mf_berries.png) | 665 | 386 | 1 | 1 | -385 | 641 | 338 | 48 × 48 |
| M168 | [spr_mf_berries](references/existing/spr_mf_berries.png) | 361 | 767 | 1 | 1 | -766 | 337 | 719 | 48 × 48 |
| M169 | [spr_mf_berries](references/existing/spr_mf_berries.png) | 1745 | 520 | 1 | 1 | -519 | 1721 | 472 | 48 × 48 |
| M170 | [spr_mf_berries](references/existing/spr_mf_berries.png) | 1570 | 864 | 1 | 1 | -863 | 1546 | 816 | 48 × 48 |
| M171 | [spr_mf_berries](references/existing/spr_mf_berries.png) | 2033 | 1297 | 1 | 1 | -1296 | 2009 | 1249 | 48 × 48 |
| M172 | [spr_mf_berries](references/existing/spr_mf_berries.png) | 2580 | 1016 | 1 | 1 | -1015 | 2556 | 968 | 48 × 48 |

## Силуэты S001–S061

Уже входят в слои thicket и frame. Указаны центр по X, нижний пиксель по Y, коэффициент масштаба, вертикальное отражение и тон. Повторно ставить не нужно.

| ID | Основа | X | Низ Y | SX | Переворот Y | Тон | Слой |
|---|---|---|---|---|---|---|---|
| S001 | spr_mf_bare_b | 147 | 256 | -1.36 | нет | 3 | thicket |
| S002 | spr_mf_bare_b | 418 | 122 | -1.36 | нет | 3 | thicket |
| S003 | spr_mf_bare_b | 710 | 124 | -1.36 | нет | 3 | thicket |
| S004 | spr_mf_bare_b | 875 | 104 | -1.36 | нет | 3 | thicket |
| S005 | spr_mf_bare_b | 1090 | 180 | -1.36 | нет | 3 | thicket |
| S006 | spr_mf_bare_b | 1313 | 171 | -1.36 | нет | 3 | thicket |
| S007 | spr_mf_bare_b | 1630 | 121 | 1.4 | нет | 3 | thicket |
| S008 | spr_mf_bare_b | 1839 | 241 | -1.36 | нет | 3 | thicket |
| S009 | spr_mf_bare_b | 2066 | 214 | 1.4 | нет | 3 | thicket |
| S010 | spr_mf_bare_b | 2324 | 149 | 1.4 | нет | 3 | thicket |
| S011 | spr_mf_bare_b | 2540 | 291 | -1.36 | нет | 3 | thicket |
| S012 | spr_mf_bare_b | 2562 | 454 | 1.4 | нет | 3 | thicket |
| S013 | spr_mf_bare_b | 780 | 797 | 1.4 | нет | 3 | thicket |
| S014 | spr_mf_bare_b | 935 | 774 | 1.4 | нет | 3 | thicket |
| S015 | spr_mf_bare_b | 2007 | 474 | -1.36 | нет | 3 | thicket |
| S016 | spr_mf_bare_b | 2500 | 1367 | -1.36 | нет | 3 | thicket |
| S017 | spr_mf_bare_b | 2185 | 1427 | -1.36 | нет | 3 | thicket |
| S018 | spr_mf_bare_b | 752 | 1503 | -1.36 | нет | 3 | thicket |
| S019 | spr_mf_bare_b | 1346 | 869 | 1.4 | нет | 3 | thicket |
| S020 | spr_mf_bare_b | 118 | 783 | 1.4 | нет | 3 | thicket |
| S021 | spr_mf_bare_b | 2617 | 1164 | 1.4 | нет | 3 | thicket |
| S022 | spr_mf_bare_b | 881 | 1517 | -1.36 | нет | 3 | thicket |
| S023 | spr_mfqwood_crook | 362 | 114 | 1.65 | нет | 2 | thicket |
| S024 | spr_mfqwood_crook | 787 | 87 | 1.79 | нет | 2 | thicket |
| S025 | spr_mfqwood_crook | 1794 | 150 | -1.65 | нет | 2 | thicket |
| S026 | spr_mfqwood_crook | 2022 | 196 | -1.5 | нет | 2 | thicket |
| S027 | spr_mfqwood_crook | 2362 | 202 | 1.26 | нет | 2 | thicket |
| S028 | spr_mfqwood_crook | 2563 | 225 | -1.6 | нет | 2 | thicket |
| S029 | spr_mfqwood_crook | 70 | 990 | 1.48 | нет | 2 | thicket |
| S030 | spr_mfqwood_crook | 46 | 699 | 1.35 | нет | 2 | thicket |
| S031 | spr_mfqwood_crook | 2594 | 1287 | -1.5 | нет | 2 | thicket |
| S032 | spr_mfqwood_crook | 2416 | 1455 | -1.53 | нет | 2 | thicket |
| S033 | spr_mfqwood_crook | 1947 | 1528 | -1.35 | нет | 2 | thicket |
| S034 | spr_mfqwood_crook | 1480 | 1583 | 1.43 | нет | 2 | thicket |
| S035 | spr_mfqwood_crook | 879 | 1579 | 1.39 | нет | 2 | thicket |
| S036 | spr_mfqwood_crook | 335 | 1519 | 1.66 | нет | 2 | thicket |
| S037 | spr_mfqwood_crook | -4 | 202 | 1.51 | да | 1 | frame |
| S038 | spr_mfqwood_crook | 36 | 86 | 1.84 | да | 1 | frame |
| S039 | spr_mfqwood_crook | 24 | 711 | 1.44 | нет | 1 | frame |
| S040 | spr_mfqwood_crook | 5 | 993 | 1.25 | нет | 1 | frame |
| S041 | spr_mfqwood_crook | 12 | 1572 | 1.61 | нет | 1 | frame |
| S042 | spr_mfqwood_crook | 2680 | 230 | -1.81 | да | 1 | frame |
| S043 | spr_mfqwood_crook | 2694 | 388 | -1.39 | нет | 1 | frame |
| S044 | spr_mfqwood_crook | 2716 | 761 | -1.11 | нет | 1 | frame |
| S045 | spr_mfqwood_crook | 2679 | 1168 | -1.43 | нет | 1 | frame |
| S046 | spr_mfqwood_crook | 2653 | 1565 | -1.83 | нет | 1 | frame |
| S047 | spr_mfqwood_crook | 2397 | 1641 | -1.43 | нет | 1 | frame |
| S048 | spr_mfqwood_crook | 1081 | 1654 | 1.42 | нет | 1 | frame |
| S049 | spr_mfqwood_crook | 380 | 1669 | 1.61 | нет | 1 | frame |
| S050 | spr_mfqwood_crook | 2059 | 1673 | -1.55 | нет | 1 | frame |
| S051 | spr_mf_bare_b | 486 | 34 | 1.51 | да | 1 | frame |
| S052 | spr_mf_bare_b | 1163 | 67 | -1.76 | да | 1 | frame |
| S053 | spr_mf_bare_b | 1511 | 29 | 1.51 | да | 1 | frame |
| S054 | spr_mf_bare_b | 2208 | 41 | 1.72 | да | 1 | frame |
| S055 | spr_mf_bare_b | 2479 | 59 | -1.27 | да | 1 | frame |
| S056 | spr_mf_bare_b | 133 | 1627 | 1.52 | нет | 1 | frame |
| S057 | spr_mf_bare_b | 673 | 1638 | 1.43 | нет | 1 | frame |
| S058 | spr_mf_bare_b | 1190 | 1636 | -1.26 | нет | 1 | frame |
| S059 | spr_mf_bare_b | 1695 | 1620 | -1.39 | нет | 1 | frame |
| S060 | spr_mf_bare_b | 2236 | 1617 | -1.54 | нет | 1 | frame |
| S061 | spr_mf_bare_b | 2614 | 1588 | -1.5 | нет | 1 | frame |

## Свет L001–L173

Эти позиции уже заданы в Create. Сила в игре равна intensity × gain. В таблице последнее значение округлено до шести знаков. Привязка к персонажу заменяет исходные X, Y каждый кадр.

| ID | X | Y | Радиусы | RGB | Профиль | Сила в игре | Привязка |
|---|---|---|---|---|---|---|---|
| L001 | 349 | 109 | 17, 17 | #ff9a26 | 2 | 0.41 | мир |
| L002 | 349 | 134 | 45, 45 | #44e6e9 | 2 | 0.2 | мир |
| L003 | 1488 | 142 | 75, 75 | #ff9e46 | 2 | 0.36 | мир |
| L004 | 1488 | 215 | 141, 104 | #9549ea | 2 | 0.64 | мир |
| L005 | 1437 | 215 | 32, 32 | #d079f3 | 2 | 0.55 | мир |
| L006 | 1466 | 215 | 32, 32 | #d079f3 | 2 | 0.55 | мир |
| L007 | 1491 | 215 | 32, 32 | #d079f3 | 2 | 0.55 | мир |
| L008 | 1537 | 215 | 32, 32 | #d079f3 | 2 | 0.55 | мир |
| L009 | 371 | 232 | 52, 52 | #ba49fd | 2 | 0.31 | мир |
| L010 | 1645 | 229 | 48, 48 | #24e9f4 | 2 | 0.42 | мир |
| L011 | 286 | 275 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L012 | 286 | 266 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L013 | 1601 | 273 | 71, 59 | #56f3f3 | 2 | 0.27 | мир |
| L014 | 1601 | 264 | 25, 25 | #56f3f3 | 2 | 0.37 | мир |
| L015 | 1342 | 288 | 71, 59 | #56f3f3 | 2 | 0.27 | мир |
| L016 | 1342 | 279 | 25, 25 | #56f3f3 | 2 | 0.37 | мир |
| L017 | 684 | 302 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L018 | 684 | 293 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L019 | 466 | 284 | 36, 36 | #ff9c21 | 2 | 0.38 | мир |
| L020 | 277 | 320 | 48, 48 | #24e9f4 | 2 | 0.42 | мир |
| L021 | 1661 | 319 | 86, 86 | #ab4af8 | 2 | 0.37 | мир |
| L022 | 1661 | 319 | 29, 29 | #cd72fc | 2 | 0.57 | мир |
| L023 | 988 | 394 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L024 | 988 | 385 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L025 | 1335 | 334 | 86, 86 | #ab4af8 | 2 | 0.37 | мир |
| L026 | 1335 | 334 | 29, 29 | #cd72fc | 2 | 0.57 | мир |
| L027 | 757 | 374 | 91, 91 | #ff8533 | 2 | 0.48 | мир |
| L028 | 757 | 374 | 38, 38 | #ff9033 | 2 | 0.69 | мир |
| L029 | 849 | 374 | 91, 91 | #ff8533 | 2 | 0.48 | мир |
| L030 | 849 | 374 | 38, 38 | #ff9033 | 2 | 0.69 | мир |
| L031 | 814 | 416 | 153, 66 | #ff8433 | 2 | 0.23 | мир |
| L032 | 115 | 414 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L033 | 115 | 384 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L034 | 115 | 384 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L035 | 115 | 384 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L036 | 2148 | 463 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L037 | 2148 | 454 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L038 | 56 | 471 | 76, 76 | #ffcd81 | 2 | 0.0558 | obj_max |
| L039 | 971 | 481 | 42, 42 | #ffab33 | 2 | 0.32 | мир |
| L040 | 905 | 502 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L041 | 905 | 472 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L042 | 905 | 472 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L043 | 905 | 472 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L044 | 1592 | 512 | 42, 42 | #ffab33 | 2 | 0.32 | мир |
| L045 | 1658 | 518 | 71, 59 | #56f3f3 | 2 | 0.27 | мир |
| L046 | 1658 | 509 | 25, 25 | #56f3f3 | 2 | 0.37 | мир |
| L047 | 1504 | 537 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L048 | 1504 | 507 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L049 | 1504 | 507 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L050 | 1504 | 507 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L051 | 2335 | 564 | 120, 120 | #f67833 | 2 | 0.25 | мир |
| L052 | 2333 | 560 | 38, 38 | #ffa623 | 2 | 0.63 | мир |
| L053 | 2335 | 619 | 97, 38 | #31d2ab | 2 | 0.32 | мир |
| L054 | 2281 | 599 | 31, 31 | #58ecee | 2 | 0.48 | мир |
| L055 | 2381 | 599 | 31, 31 | #58ecee | 2 | 0.48 | мир |
| L056 | 395 | 617 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L057 | 395 | 587 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L058 | 395 | 587 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L059 | 395 | 587 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L060 | 1025 | 634 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L061 | 1025 | 604 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L062 | 1025 | 604 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L063 | 1025 | 604 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L064 | 2475 | 638 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L065 | 2475 | 629 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L066 | 2526 | 647 | 48, 48 | #24e9f4 | 2 | 0.42 | мир |
| L067 | 305 | 669 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L068 | 305 | 660 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L069 | 2235 | 689 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L070 | 2235 | 680 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L071 | 1492 | 721 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L072 | 1492 | 712 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L073 | 950 | 706 | 17, 17 | #ff9a26 | 2 | 0.41 | мир |
| L074 | 950 | 731 | 45, 45 | #44e6e9 | 2 | 0.2 | мир |
| L075 | 893 | 748 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L076 | 893 | 739 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L077 | 1442 | 747 | 48, 48 | #24e9f4 | 2 | 0.42 | мир |
| L078 | 1612 | 773 | 71, 59 | #56f3f3 | 2 | 0.27 | мир |
| L079 | 1612 | 764 | 25, 25 | #56f3f3 | 2 | 0.37 | мир |
| L080 | 2232 | 781 | 122, 122 | #1be5ab | 2 | 0.29 | мир |
| L081 | 2232 | 777 | 50, 50 | #5dffd7 | 2 | 0.34 | мир |
| L082 | 2286 | 819 | 44, 44 | #e6fb86 | 2 | 0.1624 | obj_frog_cookie |
| L083 | 333 | 828 | 52, 52 | #ba49fd | 2 | 0.31 | мир |
| L084 | 1518 | 817 | 17, 17 | #ff9a26 | 2 | 0.41 | мир |
| L085 | 1518 | 842 | 45, 45 | #44e6e9 | 2 | 0.2 | мир |
| L086 | 1355 | 847 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L087 | 1355 | 838 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L088 | 830 | 850 | 71, 59 | #56f3f3 | 2 | 0.27 | мир |
| L089 | 830 | 841 | 25, 25 | #56f3f3 | 2 | 0.37 | мир |
| L090 | 2486 | 863 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L091 | 2486 | 833 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L092 | 2486 | 833 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L093 | 2486 | 833 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L094 | 636 | 877 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L095 | 636 | 847 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L096 | 636 | 847 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L097 | 636 | 847 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L098 | 948 | 879 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L099 | 948 | 870 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L100 | 1698 | 915 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L101 | 1698 | 906 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L102 | 2422 | 946 | 52, 52 | #ba49fd | 2 | 0.31 | мир |
| L103 | 1954 | 823 | 82, 82 | #ffba67 | 2 | 0.29 | мир |
| L104 | 1954 | 823 | 22, 22 | #ffab30 | 2 | 0.67 | мир |
| L105 | 2122 | 1019 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L106 | 2122 | 989 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L107 | 2122 | 989 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L108 | 2122 | 989 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L109 | 113 | 1028 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L110 | 113 | 998 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L111 | 113 | 998 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L112 | 113 | 998 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L113 | 1547 | 1024 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L114 | 429 | 1098 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L115 | 429 | 1089 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L116 | 2454 | 1080 | 17, 17 | #ff9a26 | 2 | 0.41 | мир |
| L117 | 2454 | 1105 | 45, 45 | #44e6e9 | 2 | 0.2 | мир |
| L118 | 1147 | 1109 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L119 | 354 | 1069 | 125, 125 | #ffb035 | 2 | 0.2784 | мир |
| L120 | 354 | 1069 | 54, 54 | #ffaf2c | 2 | 0.4526 | мир |
| L121 | 354 | 1070 | 22, 22 | #fbe291 | 2 | 0.3834 | мир |
| L122 | 1740 | 1134 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L123 | 794 | 1135 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L124 | 794 | 1126 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L125 | 2264 | 1147 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L126 | 2264 | 1138 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L127 | 981 | 1149 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L128 | 1461 | 1160 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L129 | 1122 | 1129 | 72, 72 | #f7982f | 2 | 0.48 | мир |
| L130 | 1122 | 1129 | 23, 23 | #ff9414 | 2 | 0.79 | мир |
| L131 | 625 | 1185 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L132 | 625 | 1176 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L133 | 107 | 1184 | 48, 48 | #24e9f4 | 2 | 0.42 | мир |
| L134 | 1275 | 1196 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L135 | 363 | 1189 | 90, 90 | #ff813a | 2 | 0.08 | мир |
| L136 | 374 | 1197 | 32, 32 | #ff982c | 2 | 0.2948 | мир |
| L137 | 1232 | 1218 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L138 | 1036 | 1221 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L139 | 56 | 1167 | 86, 86 | #ab4af8 | 2 | 0.37 | мир |
| L140 | 56 | 1167 | 29, 29 | #cd72fc | 2 | 0.57 | мир |
| L141 | 1478 | 1233 | 29, 22 | #dc75c9 | 2 | 0.22 | мир |
| L142 | 2403 | 1231 | 52, 52 | #ba49fd | 2 | 0.31 | мир |
| L143 | 2093 | 1250 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L144 | 2093 | 1241 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L145 | 458 | 1244 | 36, 36 | #ff9c21 | 2 | 0.38 | мир |
| L146 | 614 | 1279 | 103, 66 | #ff8a28 | 1.8 | 0.35 | мир |
| L147 | 614 | 1249 | 62, 62 | #ff7d21 | 2 | 0.58 | мир |
| L148 | 614 | 1249 | 23, 23 | #ffac29 | 2 | 0.59 | мир |
| L149 | 614 | 1249 | 10, 10 | #ffda76 | 2 | 0.57 | мир |
| L150 | 1566 | 1269 | 85, 85 | #39bbbf | 2 | 0.1276 | мир |
| L151 | 1566 | 1277 | 18, 18 | #ffcd58 | 2 | 0.22 | мир |
| L152 | 2486 | 1283 | 48, 48 | #24e9f4 | 2 | 0.42 | мир |
| L153 | 2130 | 1285 | 86, 86 | #ab4af8 | 2 | 0.37 | мир |
| L154 | 2130 | 1285 | 29, 29 | #cd72fc | 2 | 0.57 | мир |
| L155 | 182 | 1386 | 52, 52 | #ba49fd | 2 | 0.31 | мир |
| L156 | 1898 | 1416 | 52, 52 | #ba49fd | 2 | 0.31 | мир |
| L157 | 1411 | 1485 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L158 | 1411 | 1476 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L159 | 1780 | 1476 | 17, 17 | #ff9a26 | 2 | 0.41 | мир |
| L160 | 1780 | 1501 | 45, 45 | #44e6e9 | 2 | 0.2 | мир |
| L161 | 1105 | 1513 | 59, 49 | #36e2f3 | 2 | 0.27 | мир |
| L162 | 1105 | 1504 | 25, 25 | #36e2f3 | 2 | 0.37 | мир |
| L163 | 1368 | 1132 | 62, 62 | #54e6dd | 2 | 0.17 | мир |
| L164 | 1367 | 1132 | 22, 22 | #ffae3d | 2 | 0.26 | мир |
| L165 | 1485 | 269 | 134, 67 | #9a4eff | 2 | 0.25 | мир |
| L166 | 1854 | 940 | 98, 98 | #3e468f | 2 | 0.22 | мир |
| L167 | 232 | 385 | 106, 106 | #634ba3 | 2 | 0.29 | мир |
| L168 | 365 | 1191 | 184, 138 | #f89d58 | 2 | 0.1026 | мир |
| L169 | 1570 | 1276 | 142, 71 | #49dcca | 2 | 0.1672 | мир |
| L170 | 2475 | 1376 | 207, 207 | #7436ec | 2 | 0.18 | мир |
| L171 | 1780 | 318 | 195, 156 | #8e4eef | 2 | 0.25 | мир |
| L172 | 272 | 852 | 137, 96 | #9841c0 | 2 | 0.19 | мир |
| L173 | 1368 | 1109 | 220, 161 | #1379c0 | 2 | 0.14 | мир |
