# Ледяные пятнашки · карта сборки

Комната `rm_trial_2_ice` занимает 960 × 540 px. Начало координат в левом верхнем углу, X вправо, Y вниз. Позиции даны в пикселях комнаты 1×. Для поиска строки в [карте](preview/Map.html) набери её ID. Имя ресурса в таблице открывает нужный PNG. [Каталог импорта](assets.csv) содержит также оба сменных состояния двери.

В GameMaker используй X и Y вместе с опорой ox, oy. Левый верхний пиксель для обычного кадра равен (X − ox, Y − oy), для зеркального (X + ox − ширина, Y − oy). Масштаб по Y всегда 1. Размеры и оттенки уже применены. Отрицательные координаты нужны для естественного обрезания свода и скал. В CSV и JSON исходные rawScale и rawTint оставлены для художника.

ID следуют порядку сборки контрольного кадра до диалога. В игре I229 идёт под героиней в Draw, I247 существует только в сравнении. Позиции, которые меняются, указаны в стартовом состоянии. [Три состояния двери и раскол льда](alternates.csv) · [все 72 сочетания ID и ячейки](tile_positions.csv) · [переходы](game_states.csv). Режим normal означает обычную прозрачность, add — сложение света. У I167 прозрачность 0,68, у I177 и I178 она зависит от flick.

Строки с источником «игра» описывают имеющиеся спрайты и служебные кадры. Их переносить из references в ресурсы не нужно. [ТЗ Клоду](Claude_Ice_Trial_RU.md) содержит схему замены и контрольные точки.

## Дальний план · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I001 | Подземное озеро | [spr_it2_lake](art/ground/spr_it2_lake.png) | 0, 0 | 0, 0 | 960×540 | 1 | normal | всегда | фон |
| I002 | Брызги водопада | [spr_it2_falls_115](art/fx/spr_it2_falls_115.png) | 115, 405 | 75, 193 | 151×308 | 1 | add | всегда | свет |
| I003 | Брызги водопада | [spr_it2_falls_894](art/fx/spr_it2_falls_894.png) | 894, 405 | 75, 202 | 141×317 | 1 | add | всегда | свет |
| I004 | Дальние искры | [spr_it2_distance](art/fx/spr_it2_distance.png) | 0, 35 | 0, 0 | 960×402 | 1 | add | всегда | свет |
| I005 | Края пещеры | [spr_it2_cavern](art/ground/spr_it2_cavern.png) | 0, 0 | 0, 0 | 960×540 | 1 | normal | всегда | кладка |

## Дальние фонари · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I006 | Цепь фонаря | [spr_it2_wire_55](art/new/spr_it2_wire_55.png) | 55, 0 | 2, 0 | 5×258 | 1 | normal | всегда | декор |
| I007 | Подвесной фонарь | [spr_it2_lamp](art/new/spr_it2_lamp.png) | 55, 311 | 11, 58 | 23×58 | 1 | normal | всегда | декор |
| I008 | Цепь фонаря | [spr_it2_wire_155](art/new/spr_it2_wire_155.png) | 155, 0 | 2, 0 | 5×114 | 1 | normal | всегда | декор |
| I009 | Подвесной фонарь | [spr_it2_lamp_02](art/new/spr_it2_lamp_02.png) | 155, 148 | 7, 39 | 16×39 | 1 | normal | всегда | декор |
| I010 | Цепь фонаря | [spr_it2_wire_820](art/new/spr_it2_wire_820.png) | 820, 0 | 2, 0 | 5×210 | 1 | normal | всегда | декор |
| I011 | Подвесной фонарь | [spr_it2_lamp_03](art/new/spr_it2_lamp_03.png) | 820, 252 | 10, 51 | 20×51 | 1 | normal | всегда | декор |
| I012 | Цепь фонаря | [spr_it2_wire_865](art/new/spr_it2_wire_865.png) | 865, 0 | 2, 0 | 5×130 | 1 | normal | всегда | декор |
| I013 | Подвесной фонарь | [spr_it2_lamp_04](art/new/spr_it2_lamp_04.png) | 865, 157 | 6, 34 | 13×34 | 1 | normal | всегда | декор |

## Верхний свод · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I014 | Каменный свод | [spr_it2_vault](art/new/spr_it2_vault.png) | 32, -32 | 130, 0 | 261×170 | 1 | normal | всегда | декор |
| I015 | Каменный свод | [spr_it2_vault_02](art/new/spr_it2_vault_02.png) | 142, -58 | 85, 0 | 169×110 | -1 | normal | всегда | декор |
| I016 | Каменный свод | [spr_it2_vault_03](art/new/spr_it2_vault_03.png) | 249, -35 | 90, 0 | 180×117 | 1 | normal | всегда | декор |
| I017 | Каменный свод | [spr_it2_vault_04](art/new/spr_it2_vault_04.png) | 382, -61 | 75, 0 | 149×97 | -1 | normal | всегда | декор |
| I018 | Каменный свод | [spr_it2_vault_05](art/new/spr_it2_vault_05.png) | 512, -68 | 88, 0 | 176×115 | 1 | normal | всегда | декор |
| I019 | Каменный свод | [spr_it2_vault_06](art/new/spr_it2_vault_06.png) | 654, -56 | 85, 0 | 169×110 | 1 | normal | всегда | декор |
| I020 | Каменный свод | [spr_it2_vault_07](art/new/spr_it2_vault_07.png) | 796, -60 | 108, 0 | 216×140 | -1 | normal | всегда | декор |
| I021 | Каменный свод | [spr_it2_vault_08](art/new/spr_it2_vault_08.png) | 937, -52 | 139, 0 | 279×181 | 1 | normal | всегда | декор |
| I022 | Ледяной навес | [spr_it2_glacier](art/new/spr_it2_glacier.png) | 115, -37 | 90, 0 | 180×102 | -1 | normal | всегда | декор |
| I023 | Ледяной навес | [spr_it2_glacier_02](art/new/spr_it2_glacier_02.png) | 31, 17 | 68, 0 | 136×77 | 1 | normal | всегда | декор |
| I024 | Ледяной навес | [spr_it2_glacier_03](art/new/spr_it2_glacier_03.png) | 922, -23 | 82, 0 | 165×93 | -1 | normal | всегда | декор |
| I025 | Ледяной навес | [spr_it2_glacier_04](art/new/spr_it2_glacier_04.png) | 800, -17 | 62, 0 | 125×70 | 1 | normal | всегда | декор |
| I026 | Ледяной навес | [spr_it2_glacier_05](art/new/spr_it2_glacier_05.png) | 871, -44 | 67, 0 | 135×76 | 1 | normal | всегда | декор |
| I027 | Ледяные колокольчики | [spr_it2_bells](art/new/spr_it2_bells.png) | 198, -10 | 40, 0 | 79×63 | 1 | normal | всегда | декор |
| I028 | Ледяные колокольчики | [spr_it2_bells_02](art/new/spr_it2_bells_02.png) | 737, -4 | 41, 0 | 83×65 | -1 | normal | всегда | декор |
| I029 | Каменный свод | [spr_it2_vault_09](art/new/spr_it2_vault_09.png) | 0, -6 | 128, 0 | 256×166 | -1 | normal | всегда | декор |
| I030 | Каменный свод | [spr_it2_vault_10](art/new/spr_it2_vault_10.png) | 991, -13 | 128, 0 | 256×166 | 1 | normal | всегда | декор |

## Северная стена · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I031 | Северная стена | [spr_it2_masonry](art/ground/spr_it2_masonry.png) | 209, 0 | 0, 0 | 542×182 | 1 | normal | всегда | кладка |
| I032 | Колонна со звездой | [spr_it2_pillar](art/new/spr_it2_pillar.png) | 215, 178 | 30, 181 | 61×181 | 1 | normal | всегда | декор |
| I033 | Колонна со звездой | [spr_it2_pillar_02](art/new/spr_it2_pillar_02.png) | 746, 178 | 31, 181 | 61×181 | -1 | normal | всегда | декор |
| I034 | Колонна со звездой | [spr_it2_pillar_03](art/new/spr_it2_pillar_03.png) | 479, 178 | 26, 154 | 52×154 | 1 | normal | всегда | декор |
| I035 | Лунное знамя | [spr_it2_moonflag](art/new/spr_it2_moonflag.png) | 262, 155 | 28, 85 | 55×85 | 1 | normal | всегда | декор |
| I036 | Лунное знамя | [spr_it2_moonflag_02](art/new/spr_it2_moonflag_02.png) | 699, 153 | 27, 84 | 55×84 | -1 | normal | всегда | декор |
| I037 | Арка двери | [spr_it2_portal](art/new/spr_it2_portal.png) | 608, 177 | 72, 148 | 144×148 | 1 | normal | всегда | декор |
| I038 | Ниша двери | [spr_it2_alcove](art/ground/spr_it2_alcove.png) | 608, 166 | 40, 98 | 80×99 | 1 | normal | всегда | кладка |
| I039 | Свет ниши | [spr_it2_alcove_glow](art/fx/spr_it2_alcove_glow.png) | 608, 121 | 48, 48 | 97×97 | 1 | add | всегда | свет |
| I040 | Оправа образца | [spr_it2_hint_frame](art/new/spr_it2_hint_frame.png) | 360, 104 | 67, 72 | 134×139 | 1 | normal | всегда | декор |
| I041 | Цепь фонаря | [spr_it2_wire_447](art/new/spr_it2_wire_447.png) | 447, 0 | 2, 0 | 5×106 | 1 | normal | всегда | декор |
| I042 | Подвесной фонарь | [spr_it2_lamp_05](art/new/spr_it2_lamp_05.png) | 447, 140 | 8, 42 | 17×42 | 1 | normal | всегда | декор |
| I043 | Цепь фонаря | [spr_it2_wire_516](art/new/spr_it2_wire_516.png) | 516, 0 | 2, 0 | 5×82 | 1 | normal | всегда | декор |
| I044 | Подвесной фонарь | [spr_it2_lamp_06](art/new/spr_it2_lamp_06.png) | 516, 116 | 7, 37 | 15×37 | 1 | normal | всегда | декор |

## Иней над дверью · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I045 | Ледяной навес | [spr_it2_glacier_06](art/new/spr_it2_glacier_06.png) | 277, -34 | 66, 0 | 132×74 | 1 | normal | всегда | декор |
| I046 | Ледяной навес | [spr_it2_glacier_07](art/new/spr_it2_glacier_07.png) | 367, -42 | 59, 0 | 118×66 | 1 | normal | всегда | декор |
| I047 | Ледяной навес | [spr_it2_glacier_08](art/new/spr_it2_glacier_08.png) | 448, -34 | 63, 0 | 126×71 | 1 | normal | всегда | декор |
| I048 | Ледяной навес | [spr_it2_glacier_09](art/new/spr_it2_glacier_09.png) | 495, -38 | 59, 0 | 118×66 | -1 | normal | всегда | декор |
| I049 | Ледяной навес | [spr_it2_glacier_10](art/new/spr_it2_glacier_10.png) | 584, -37 | 56, 0 | 112×63 | 1 | normal | всегда | декор |
| I050 | Ледяной навес | [spr_it2_glacier_11](art/new/spr_it2_glacier_11.png) | 698, -31 | 77, 0 | 153×86 | -1 | normal | всегда | декор |
| I051 | Каменный свод | [spr_it2_vault_11](art/new/spr_it2_vault_11.png) | 736, -36 | 60, 0 | 121×78 | 1 | normal | всегда | декор |
| I052 | Каменный свод | [spr_it2_vault_12](art/new/spr_it2_vault_12.png) | 244, -45 | 62, 0 | 124×81 | -1 | normal | всегда | декор |
| I053 | Голубая друза | [spr_it2_quartz](art/new/spr_it2_quartz.png) | 252, 177 | 19, 31 | 38×31 | 1 | normal | всегда | декор |
| I054 | Голубая друза | [spr_it2_quartz](art/new/spr_it2_quartz.png) | 709, 176 | 19, 31 | 38×31 | -1 | normal | всегда | декор |
| I055 | Голубая друза | [spr_it2_quartz_02](art/new/spr_it2_quartz_02.png) | 532, 177 | 13, 21 | 26×21 | 1 | normal | всегда | декор |
| I056 | Голубая друза | [spr_it2_quartz_03](art/new/spr_it2_quartz_03.png) | 434, 176 | 12, 20 | 24×20 | -1 | normal | всегда | декор |

## Лёд и отражения · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I057 | Ледяной пол | [spr_it2_floor](art/ground/spr_it2_floor.png) | 224, 176 | 0, 0 | 512×320 | 1 | normal | всегда | пол |
| I058 | Проход в арену | [spr_it2_entry](art/ground/spr_it2_entry.png) | 448, 496 | 0, 0 | 64×44 | 1 | normal | всегда | пол |
| I059 | Отражение стены | [spr_it2_reflection](art/ground/spr_it2_reflection.png) | 224, 177 | 0, 0 | 512×131 | 1 | normal | всегда | отражение |
| I060 | Свет подо льдом | [spr_it2_pool_349_283](art/fx/spr_it2_pool_349_283.png) | 349, 283 | 143, 121 | 287×243 | 1 | add | всегда | свет |
| I061 | Свет подо льдом | [spr_it2_pool_624_192](art/fx/spr_it2_pool_624_192.png) | 624, 192 | 91, 93 | 183×187 | 1 | add | всегда | свет |
| I062 | Свет подо льдом | [spr_it2_pool_675_313](art/fx/spr_it2_pool_675_313.png) | 675, 313 | 67, 143 | 135×287 | 1 | add | всегда | свет |
| I063 | Свет подо льдом | [spr_it2_pool_283_404](art/fx/spr_it2_pool_283_404.png) | 283, 404 | 128, 88 | 257×177 | 1 | add | всегда | свет |
| I064 | Свет подо льдом | [spr_it2_pool_484_443](art/fx/spr_it2_pool_484_443.png) | 484, 443 | 74, 106 | 149×203 | 1 | add | всегда | свет |
| I065 | Свет подо льдом | [spr_it2_pool_701_411](art/fx/spr_it2_pool_701_411.png) | 701, 411 | 133, 118 | 267×237 | 1 | add | всегда | свет |
| I066 | Свет подо льдом | [spr_it2_pool_484_515](art/fx/spr_it2_pool_484_515.png) | 484, 515 | 48, 71 | 97×96 | 1 | add | всегда | свет |
| I067 | Трещина | [spr_it2_crack_226](art/ground/spr_it2_crack_226.png) | 226, 368 | 0, 54 | 85×56 | 1 | normal | всегда | лёд |
| I068 | Трещина | [spr_it2_crack_255](art/ground/spr_it2_crack_255.png) | 255, 356 | 0, 0 | 65×25 | 1 | normal | всегда | лёд |
| I069 | Трещина | [spr_it2_crack_735](art/ground/spr_it2_crack_735.png) | 735, 249 | 130, 0 | 131×86 | 1 | normal | всегда | лёд |
| I070 | Трещина | [spr_it2_crack_686](art/ground/spr_it2_crack_686.png) | 686, 266 | 28, 22 | 29×24 | 1 | normal | всегда | лёд |
| I071 | Трещина | [spr_it2_crack_729](art/ground/spr_it2_crack_729.png) | 729, 429 | 137, 82 | 138×84 | 1 | normal | всегда | лёд |
| I072 | Трещина | [spr_it2_crack_684](art/ground/spr_it2_crack_684.png) | 684, 402 | 40, 0 | 41×42 | 1 | normal | всегда | лёд |
| I073 | Трещина | [spr_it2_crack_286](art/ground/spr_it2_crack_286.png) | 286, 495 | 0, 59 | 123×61 | 1 | normal | всегда | лёд |
| I074 | Трещина | [spr_it2_crack_337](art/ground/spr_it2_crack_337.png) | 337, 461 | 2, 33 | 9×35 | 1 | normal | всегда | лёд |
| I075 | Трещина | [spr_it2_crack_523](art/ground/spr_it2_crack_523.png) | 523, 176 | 77, 0 | 78×78 | 1 | normal | всегда | лёд |
| I076 | Трещина | [spr_it2_crack_512](art/ground/spr_it2_crack_512.png) | 512, 202 | 0, 0 | 50×65 | 1 | normal | всегда | лёд |
| I077 | Трещина | [spr_it2_crack_575](art/ground/spr_it2_crack_575.png) | 575, 495 | 58, 65 | 59×67 | 1 | normal | всегда | лёд |
| I078 | Риски на льду | [spr_it2_glints](art/fx/spr_it2_glints.png) | 240, 193 | 0, 0 | 490×288 | 1 | add | всегда | свет |
| I079 | Ледяная кайма | [spr_it2_fillet](art/fx/spr_it2_fillet.png) | 233, 186 | 0, 0 | 494×354 | 1 | add | всегда | свет |
| I080 | Угол каймы | [spr_it2_corner_237_190](art/fx/spr_it2_corner_237_190.png) | 237, 190 | 0, 0 | 37×37 | 1 | add | всегда | свет |
| I081 | Угол каймы | [spr_it2_corner_237_482](art/fx/spr_it2_corner_237_482.png) | 237, 482 | 0, 36 | 37×37 | 1 | add | всегда | свет |
| I082 | Угол каймы | [spr_it2_corner_722_190](art/fx/spr_it2_corner_722_190.png) | 722, 190 | 36, 0 | 37×37 | 1 | add | всегда | свет |
| I083 | Угол каймы | [spr_it2_corner_722_482](art/fx/spr_it2_corner_722_482.png) | 722, 482 | 36, 36 | 37×37 | 1 | add | всегда | свет |

## Западный край · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I084 | Левый борт | [spr_it2_rail_224](art/ground/spr_it2_rail_224.png) | 197, 174 | 0, 0 | 27×366 | 1 | normal | всегда | кладка |
| I085 | Застёжка с самоцветом | [spr_it2_clasp_224_222](art/new/spr_it2_clasp_224_222.png) | 209, 222 | 16, 10 | 31×22 | 1 | normal | всегда | декор |
| I086 | Застёжка с самоцветом | [spr_it2_clasp_224_360](art/new/spr_it2_clasp_224_360.png) | 209, 360 | 16, 10 | 31×22 | 1 | normal | всегда | декор |
| I087 | Застёжка с самоцветом | [spr_it2_clasp_224_473](art/new/spr_it2_clasp_224_473.png) | 209, 473 | 16, 10 | 31×22 | 1 | normal | всегда | декор |
| I088 | Скальные пики | [spr_it2_stalag_big](art/variants/spr_it2_stalag_big.png) | 201, 511 | 20, 44 | 39×44 | -1 | normal | всегда | вариант из игры |
| I089 | Голубая друза | [spr_it2_quartz_04](art/new/spr_it2_quartz_04.png) | 194, 308 | 23, 38 | 46×38 | 1 | normal | всегда | декор |
| I090 | Кристаллы | [spr_it2_jewel](art/new/spr_it2_jewel.png) | 188, 317 | 14, 28 | 28×28 | -1 | normal | всегда | декор |
| I091 | Валун | [spr_it2_rock_big](art/variants/spr_it2_rock_big.png) | 196, 337 | 24, 37 | 49×37 | -1 | normal | всегда | вариант из игры |
| I092 | Голубая друза | [spr_it2_quartz_05](art/new/spr_it2_quartz_05.png) | 202, 316 | 13, 22 | 27×22 | -1 | normal | всегда | декор |
| I093 | Ледяной навес | [spr_it2_glacier_12](art/new/spr_it2_glacier_12.png) | 193, 323 | 33, 0 | 67×38 | -1 | normal | всегда | декор |

## Восточный край · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I094 | Правый борт | [spr_it2_rail_735](art/ground/spr_it2_rail_735.png) | 736, 174 | 0, 0 | 27×366 | 1 | normal | всегда | кладка |
| I095 | Застёжка с самоцветом | [spr_it2_clasp_735_222](art/new/spr_it2_clasp_735_222.png) | 750, 222 | 14, 10 | 31×22 | 1 | normal | всегда | декор |
| I096 | Застёжка с самоцветом | [spr_it2_clasp_735_360](art/new/spr_it2_clasp_735_360.png) | 750, 360 | 14, 10 | 31×22 | 1 | normal | всегда | декор |
| I097 | Застёжка с самоцветом | [spr_it2_clasp_735_473](art/new/spr_it2_clasp_735_473.png) | 750, 473 | 14, 10 | 31×22 | 1 | normal | всегда | декор |
| I098 | Скальные пики | [spr_it2_stalag_big_02](art/variants/spr_it2_stalag_big_02.png) | 758, 511 | 19, 44 | 39×44 | 1 | normal | всегда | вариант из игры |
| I099 | Голубая друза | [spr_it2_quartz_04](art/new/spr_it2_quartz_04.png) | 765, 308 | 23, 38 | 46×38 | -1 | normal | всегда | декор |
| I100 | Кристаллы | [spr_it2_jewel](art/new/spr_it2_jewel.png) | 771, 317 | 14, 28 | 28×28 | 1 | normal | всегда | декор |
| I101 | Валун | [spr_it2_rock_big](art/variants/spr_it2_rock_big.png) | 763, 337 | 24, 37 | 49×37 | 1 | normal | всегда | вариант из игры |
| I102 | Голубая друза | [spr_it2_quartz_05](art/new/spr_it2_quartz_05.png) | 757, 316 | 13, 22 | 27×22 | 1 | normal | всегда | декор |
| I103 | Ледяной навес | [spr_it2_glacier_12](art/new/spr_it2_glacier_12.png) | 766, 323 | 33, 0 | 67×38 | 1 | normal | всегда | декор |

## Вход из арены · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I104 | Левая кромка | [spr_it2_lip_196](art/ground/spr_it2_lip_196.png) | 196, 496 | 0, 0 | 256×44 | 1 | normal | всегда | кладка |
| I105 | Правая кромка | [spr_it2_lip_512](art/ground/spr_it2_lip_512.png) | 512, 496 | 0, 0 | 256×44 | 1 | normal | всегда | кладка |
| I106 | Опора полумесяца | [spr_it2_stand_434](art/ground/spr_it2_stand_434.png) | 434, 501 | 16, 12 | 33×51 | 1 | normal | всегда | кладка |
| I107 | Месяц со звездой | [spr_it2_moon](art/new/spr_it2_moon.png) | 434, 495 | 14, 46 | 28×46 | 1 | normal | всегда | декор |
| I108 | Опора полумесяца | [spr_it2_stand_526](art/ground/spr_it2_stand_526.png) | 526, 501 | 16, 12 | 33×51 | 1 | normal | всегда | кладка |
| I109 | Месяц со звездой | [spr_it2_moon](art/new/spr_it2_moon.png) | 526, 495 | 14, 46 | 28×46 | -1 | normal | всегда | декор |
| I110 | Ледяной навес | [spr_it2_glacier_13](art/new/spr_it2_glacier_13.png) | 270, 505 | 78, 0 | 156×88 | 1 | normal | всегда | декор |
| I111 | Ледяной навес | [spr_it2_glacier_14](art/new/spr_it2_glacier_14.png) | 351, 506 | 48, 0 | 97×54 | -1 | normal | всегда | декор |
| I112 | Ледяной навес | [spr_it2_glacier_15](art/new/spr_it2_glacier_15.png) | 607, 508 | 71, 0 | 142×80 | -1 | normal | всегда | декор |
| I113 | Ледяной навес | [spr_it2_glacier_16](art/new/spr_it2_glacier_16.png) | 704, 505 | 55, 0 | 109×62 | 1 | normal | всегда | декор |
| I114 | Цепь со звёздами | [spr_it2_chain](art/new/spr_it2_chain.png) | 379, 502 | 43, 0 | 87×45 | 1 | normal | всегда | декор |
| I115 | Цепь со звёздами | [spr_it2_chain](art/new/spr_it2_chain.png) | 581, 502 | 43, 0 | 87×45 | 1 | normal | всегда | декор |

## Передний план · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I116 | Скальные пики | [spr_it2_stalag_big_03](art/variants/spr_it2_stalag_big_03.png) | 167, 506 | 21, 48 | 42×48 | -1 | normal | всегда | вариант из игры |
| I117 | Валун | [spr_it2_rock_big_02](art/variants/spr_it2_rock_big_02.png) | 103, 509 | 31, 47 | 62×47 | 1 | normal | всегда | вариант из игры |
| I118 | Скальные пики | [spr_it2_stalag_big_04](art/variants/spr_it2_stalag_big_04.png) | 60, 512 | 42, 96 | 84×96 | 1 | normal | всегда | вариант из игры |
| I119 | Сталагмиты | [spr_it2_stalag_small](art/variants/spr_it2_stalag_small.png) | 86, 522 | 23, 50 | 47×50 | 1 | normal | всегда | вариант из игры |
| I120 | Валун | [spr_it2_rock_big_03](art/variants/spr_it2_rock_big_03.png) | 181, 521 | 34, 52 | 67×52 | 1 | normal | всегда | вариант из игры |
| I121 | Голубая друза | [spr_it2_quartz_06](art/new/spr_it2_quartz_06.png) | 121, 516 | 35, 57 | 69×57 | 1 | normal | всегда | декор |
| I122 | Кристаллы | [spr_it2_jewel_02](art/new/spr_it2_jewel_02.png) | 70, 514 | 16, 32 | 32×32 | 1 | normal | всегда | декор |
| I123 | Свечи | [spr_it2_candles](art/new/spr_it2_candles.png) | 180, 517 | 12, 22 | 25×22 | 1 | normal | всегда | декор |
| I124 | Папоротник | [spr_it2_fern](art/new/spr_it2_fern.png) | 16, 525 | 54, 92 | 109×92 | -1 | normal | всегда | декор |
| I125 | Малый камень | [spr_it2_rock_small](art/variants/spr_it2_rock_small.png) | 75, 533 | 23, 33 | 46×33 | 1 | normal | всегда | вариант из игры |
| I126 | Лиловая друза | [spr_it2_crystal_mid](art/variants/spr_it2_crystal_mid.png) | 40, 509 | 21, 39 | 41×39 | 1 | normal | всегда | вариант из игры |
| I127 | Светящиеся грибы | [spr_it2_shroom](art/new/spr_it2_shroom.png) | 104, 535 | 20, 34 | 41×34 | 1 | normal | всегда | декор |
| I128 | Папоротник | [spr_it2_fern_02](art/new/spr_it2_fern_02.png) | 155, 539 | 35, 59 | 71×59 | 1 | normal | всегда | декор |
| I129 | Валун | [spr_it2_rock_big_04](art/variants/spr_it2_rock_big_04.png) | 778, 537 | 30, 46 | 60×46 | -1 | normal | всегда | вариант из игры |
| I130 | Скальные пики | [spr_it2_stalag_big_05](art/variants/spr_it2_stalag_big_05.png) | 796, 512 | 28, 64 | 56×64 | 1 | normal | всегда | вариант из игры |
| I131 | Сталагмиты | [spr_it2_stalag_small_02](art/variants/spr_it2_stalag_small_02.png) | 863, 516 | 23, 50 | 46×50 | -1 | normal | всегда | вариант из игры |
| I132 | Валун | [spr_it2_rock_big_05](art/variants/spr_it2_rock_big_05.png) | 905, 522 | 36, 56 | 73×56 | -1 | normal | всегда | вариант из игры |
| I133 | Скальные пики | [spr_it2_stalag_big_06](art/variants/spr_it2_stalag_big_06.png) | 931, 517 | 46, 104 | 92×104 | 1 | normal | всегда | вариант из игры |
| I134 | Голубая друза | [spr_it2_quartz_07](art/new/spr_it2_quartz_07.png) | 852, 534 | 43, 71 | 86×71 | -1 | normal | всегда | декор |
| I135 | Голубая друза | [spr_it2_quartz_08](art/new/spr_it2_quartz_08.png) | 769, 527 | 16, 27 | 33×27 | 1 | normal | всегда | декор |
| I136 | Свечи | [spr_it2_candles_02](art/new/spr_it2_candles_02.png) | 800, 525 | 13, 24 | 26×24 | -1 | normal | всегда | декор |
| I137 | Кристаллы | [spr_it2_jewel_03](art/new/spr_it2_jewel_03.png) | 938, 525 | 24, 47 | 47×47 | -1 | normal | всегда | декор |
| I138 | Папоротник | [spr_it2_fern_03](art/new/spr_it2_fern_03.png) | 905, 540 | 50, 85 | 101×85 | 1 | normal | всегда | декор |
| I139 | Малый камень | [spr_it2_rock_small_02](art/variants/spr_it2_rock_small_02.png) | 813, 546 | 20, 30 | 42×30 | -1 | normal | всегда | вариант из игры |
| I140 | Светящиеся грибы | [spr_it2_shroom_02](art/new/spr_it2_shroom_02.png) | 794, 547 | 15, 26 | 31×26 | -1 | normal | всегда | декор |
| I141 | Скальные пики | [spr_it2_stalag_big_07](art/variants/spr_it2_stalag_big_07.png) | 195, 563 | 20, 45 | 40×45 | -1 | normal | всегда | вариант из игры |
| I142 | Валун | [spr_it2_rock_big_06](art/variants/spr_it2_rock_big_06.png) | 40, 567 | 45, 69 | 90×69 | 1 | normal | всегда | вариант из игры |
| I143 | Валун | [spr_it2_rock_big_07](art/variants/spr_it2_rock_big_07.png) | 147, 578 | 42, 64 | 84×65 | 1 | normal | всегда | вариант из игры |
| I144 | Валун | [spr_it2_rock_big_08](art/variants/spr_it2_rock_big_08.png) | 971, 553 | 41, 64 | 83×64 | 1 | normal | всегда | вариант из игры |
| I145 | Скальные пики | [spr_it2_stalag_big_08](art/variants/spr_it2_stalag_big_08.png) | 964, 499 | 54, 124 | 109×124 | -1 | normal | всегда | вариант из игры |

## Декор из игры · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I146 | Группа сосулек | [spr_trial2_icicles_02](references/game/spr_trial2_icicles_02.png) | 252, 178 | 16, 2 | 32×32 | 1 | normal | всегда | игра |
| I147 | Сосулька | [spr_trial2_icicles_01](references/game/spr_trial2_icicles_01.png) | 444, 178 | 8, 2 | 16×32 | 1 | normal | всегда | игра |
| I148 | Мелкие сосульки | [spr_trial2_icicles_03](references/game/spr_trial2_icicles_03.png) | 520, 178 | 16, 2 | 32×16 | 1 | normal | всегда | игра |
| I149 | Висячий мох | [spr_trial2_frozen_moss_02](references/game/spr_trial2_frozen_moss_02.png) | 668, 178 | 8, 2 | 16×32 | 1 | normal | всегда | игра |
| I150 | Группа сосулек | [spr_trial2_icicles_02](references/game/spr_trial2_icicles_02.png) | 708, 178 | 16, 2 | 32×32 | 1 | normal | всегда | игра |
| I151 | Малый самоцвет | [spr_trial2_crystal_01](references/game/spr_trial2_crystal_01.png) | 240, 214 | 8, 14 | 16×16 | 1 | normal | всегда | игра |
| I152 | Лиловый самоцвет | [spr_trial2_crystal_02](references/game/spr_trial2_crystal_02.png) | 718, 230 | 16, 30 | 32×32 | 1 | normal | всегда | игра |
| I153 | Замёрзший мох | [spr_trial2_frozen_moss_01](references/game/spr_trial2_frozen_moss_01.png) | 706, 330 | 16, 14 | 32×16 | 1 | normal | всегда | игра |
| I154 | Замёрзший мох | [spr_trial2_frozen_moss_01](references/game/spr_trial2_frozen_moss_01.png) | 254, 412 | 16, 14 | 32×16 | 1 | normal | всегда | игра |
| I155 | Лиловый самоцвет | [spr_trial2_crystal_02](references/game/spr_trial2_crystal_02.png) | 244, 488 | 16, 30 | 32×32 | 1 | normal | всегда | игра |
| I156 | Малый самоцвет | [spr_trial2_crystal_01](references/game/spr_trial2_crystal_01.png) | 420, 488 | 8, 14 | 16×16 | 1 | normal | всегда | игра |
| I157 | Малый самоцвет | [spr_trial2_crystal_01](references/game/spr_trial2_crystal_01.png) | 716, 486 | 8, 14 | 16×16 | 1 | normal | всегда | игра |

## Магический круг · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I158 | Тень рун | [spr_it2_rune_shadow](art/fx/spr_it2_rune_shadow.png) | 360, 296 | 112, 112 | 225×225 | 1 | normal | всегда | тень |
| I159 | Печать пятнашек | [spr_it2_rune_ring](art/fx/spr_it2_rune_ring.png) | 360, 296 | 147, 147 | 295×295 | 1 | add | всегда | свет |

## Отражение героини · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I160 | Отражение Макс | [reflection_max](references/game/reflection_max.png) | 480, 480 | 15, 0 | 30×42 | 1 | normal | instance_exists(obj_max) | игра |
| I161 | Тень под ногами | [spr_it2_shadow](art/fx/spr_it2_shadow.png) | 480, 477 | 15, 5 | 31×9 | 1 | normal | instance_exists(obj_max) | тень |

## Образец и дверь · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I162 | Образец узора | [spr_it2_hint](art/variants/spr_it2_hint.png) | 304, 48 | 0, 0 | 112×112 | 1 | normal | всегда | оформление |
| I163 | Ключ на образце | [spr_it2_hint_key](art/variants/spr_it2_hint_key.png) | 360, 104 | 11, 11 | 22×22 | 1 | normal | всегда | оформление |
| I164 | Закрытая дверь | [spr_it2_door_0](art/variants/spr_it2_door_0.png) | 608, 176 | 32, 92 | 64×96 | 1 | normal | !T2.door_open | оформление |

## Ледяные пятнашки · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I165 | Гнездо пятнашек | [spr_it2_board](art/variants/spr_it2_board.png) | 296, 232 | 0, 0 | 128×128 | 1 | normal | всегда | оформление |
| I166 | Ключ подо льдом | [spr_trial2_silver_key](references/game/spr_trial2_silver_key.png) | 360, 296 | 11, 11 | 22×22 | 1 | normal | !T2.key_collected | игра |
| I167 | Ледяная корка | [spr_trial2_key_ice](references/game/spr_trial2_key_ice.png) | 344, 280 | 0, 0 | 32×32 | 1 | normal | !T2.solved \|\| (solve_t >= 0 && solve_t < 52) | игра |
| I168 | Плита 2 | [spr_it2_tile_2](art/variants/spr_it2_tile_2.png) | 312, 248 | 0, 0 | 32×32 | 1 | normal | T2.board[cell] == 2 | оформление |
| I169 | Плита 3 | [spr_it2_tile_3](art/variants/spr_it2_tile_3.png) | 344, 248 | 0, 0 | 32×32 | 1 | normal | T2.board[cell] == 3 | оформление |
| I170 | Плита 5 | [spr_it2_tile_5](art/variants/spr_it2_tile_5.png) | 376, 248 | 0, 0 | 32×32 | 1 | normal | T2.board[cell] == 5 | оформление |
| I171 | Плита 1 | [spr_it2_tile_1](art/variants/spr_it2_tile_1.png) | 312, 280 | 0, 0 | 32×32 | 1 | normal | T2.board[cell] == 1 | оформление |
| I172 | Плита 4 | [spr_it2_tile_4](art/variants/spr_it2_tile_4.png) | 344, 280 | 0, 0 | 32×32 | 1 | normal | T2.board[cell] == 4 | оформление |
| I173 | Плита 8 | [spr_it2_tile_8](art/variants/spr_it2_tile_8.png) | 376, 280 | 0, 0 | 32×32 | 1 | normal | T2.board[cell] == 8 | оформление |
| I174 | Плита 6 | [spr_it2_tile_6](art/variants/spr_it2_tile_6.png) | 312, 312 | 0, 0 | 32×32 | 1 | normal | T2.board[cell] == 6 | оформление |
| I175 | Плита 7 | [spr_it2_tile_7](art/variants/spr_it2_tile_7.png) | 344, 312 | 0, 0 | 32×32 | 1 | normal | T2.board[cell] == 7 | оформление |

## Героиня · obj_max

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I176 | Макс у входа | [spr_max_idle_up](references/game/spr_max_idle_up.png) | 464, 430 | 0, 0 | 32×48 | 1 | normal | instance_exists(obj_max) | игра |

## Подсветка хода · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I177 | Попадание · плита 6 | [spr_trial2_ice_tiles_5](references/game/spr_trial2_ice_tiles_5.png) | 312, 312 | 0, 0 | 32×32 | 1 | add | !T2.solved && ID == TRIAL2_GOAL[i] && !moving | игра |
| I178 | Попадание · плита 7 | [spr_trial2_ice_tiles_6](references/game/spr_trial2_ice_tiles_6.png) | 344, 312 | 0, 0 | 32×32 | 1 | add | !T2.solved && ID == TRIAL2_GOAL[i] && !moving | игра |

## Свечение самоцветов · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I179 | Блик самоцвета | [spr_it2_gem_360_44](art/fx/spr_it2_gem_360_44.png) | 360, 44 | 56, 44 | 113×101 | 1 | add | всегда | свет |
| I180 | Блик самоцвета | [spr_it2_gem_607_45](art/fx/spr_it2_gem_607_45.png) | 607, 45 | 56, 45 | 113×102 | 1 | add | всегда | свет |
| I181 | Блик самоцвета | [spr_it2_gem_210_221](art/fx/spr_it2_gem_210_221.png) | 210, 221 | 24, 24 | 49×49 | 1 | add | всегда | свет |
| I182 | Блик самоцвета | [spr_it2_gem_210_359](art/fx/spr_it2_gem_210_359.png) | 210, 359 | 24, 24 | 49×49 | 1 | add | всегда | свет |
| I183 | Блик самоцвета | [spr_it2_gem_750_221](art/fx/spr_it2_gem_750_221.png) | 750, 221 | 24, 24 | 49×49 | 1 | add | всегда | свет |
| I184 | Блик самоцвета | [spr_it2_gem_750_359](art/fx/spr_it2_gem_750_359.png) | 750, 359 | 24, 24 | 49×49 | 1 | add | всегда | свет |
| I185 | Блик самоцвета | [spr_it2_gem_434_501](art/fx/spr_it2_gem_434_501.png) | 434, 501 | 24, 24 | 49×49 | 1 | add | всегда | свет |
| I186 | Блик самоцвета | [spr_it2_gem_526_501](art/fx/spr_it2_gem_526_501.png) | 526, 501 | 24, 24 | 49×49 | 1 | add | всегда | свет |
| I187 | Блик самоцвета | [spr_it2_gem_360_165](art/fx/spr_it2_gem_360_165.png) | 360, 165 | 24, 24 | 49×49 | 1 | add | всегда | свет |

## Свет фонарей и свечей · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I188 | Огонёк фонаря | [spr_it2_lamp_light_55](art/fx/spr_it2_lamp_light_55.png) | 55, 291 | 55, 95 | 151×191 | 1 | add | всегда | свет |
| I189 | Огонёк фонаря | [spr_it2_lamp_light_155](art/fx/spr_it2_lamp_light_155.png) | 155, 134 | 64, 64 | 129×129 | 1 | add | всегда | свет |
| I190 | Огонёк фонаря | [spr_it2_lamp_light_820](art/fx/spr_it2_lamp_light_820.png) | 820, 234 | 83, 83 | 167×167 | 1 | add | всегда | свет |
| I191 | Огонёк фонаря | [spr_it2_lamp_light_865](art/fx/spr_it2_lamp_light_865.png) | 865, 145 | 55, 55 | 111×111 | 1 | add | всегда | свет |
| I192 | Огонёк фонаря | [spr_it2_lamp_light_447](art/fx/spr_it2_lamp_light_447.png) | 447, 126 | 68, 68 | 137×137 | 1 | add | всегда | свет |
| I193 | Огонёк фонаря | [spr_it2_lamp_light_516](art/fx/spr_it2_lamp_light_516.png) | 516, 103 | 61, 61 | 123×123 | 1 | add | всегда | свет |
| I194 | Пламя и искры | [spr_it2_candle_180](art/fx/spr_it2_candle_180.png) | 180, 506 | 54, 54 | 109×88 | 1 | add | всегда | свет |
| I195 | Пламя и искры | [spr_it2_candle_800](art/fx/spr_it2_candle_800.png) | 800, 514 | 54, 54 | 109×80 | 1 | add | всегда | свет |

## Свет льда и полумесяцев · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I196 | Холодное сияние | [spr_it2_light_194](art/fx/spr_it2_light_194.png) | 194, 297 | 56, 56 | 113×113 | 1 | add | всегда | свет |
| I197 | Холодное сияние | [spr_it2_light_767](art/fx/spr_it2_light_767.png) | 767, 297 | 56, 56 | 113×113 | 1 | add | всегда | свет |
| I198 | Холодное сияние | [spr_it2_light_708](art/fx/spr_it2_light_708.png) | 708, 158 | 37, 37 | 75×75 | 1 | add | всегда | свет |
| I199 | Холодное сияние | [spr_it2_light_251](art/fx/spr_it2_light_251.png) | 251, 155 | 39, 39 | 79×79 | 1 | add | всегда | свет |
| I200 | Холодное сияние | [spr_it2_light_417](art/fx/spr_it2_light_417.png) | 417, 121 | 56, 56 | 113×113 | 1 | add | всегда | свет |
| I201 | Холодное сияние | [spr_it2_light_285](art/fx/spr_it2_light_285.png) | 285, 66 | 62, 62 | 125×125 | 1 | add | всегда | свет |
| I202 | Холодное сияние | [spr_it2_light_122](art/fx/spr_it2_light_122.png) | 122, 484 | 81, 81 | 163×137 | 1 | add | всегда | свет |
| I203 | Холодное сияние | [spr_it2_light_42](art/fx/spr_it2_light_42.png) | 42, 484 | 42, 52 | 95×105 | 1 | add | всегда | свет |
| I204 | Холодное сияние | [spr_it2_light_847](art/fx/spr_it2_light_847.png) | 847, 492 | 80, 80 | 161×128 | 1 | add | всегда | свет |
| I205 | Холодное сияние | [spr_it2_light_927](art/fx/spr_it2_light_927.png) | 927, 490 | 52, 52 | 85×102 | 1 | add | всегда | свет |
| I206 | Холодное сияние | [spr_it2_light_701](art/fx/spr_it2_light_701.png) | 701, 235 | 80, 80 | 161×161 | 1 | add | всегда | свет |
| I207 | Холодное сияние | [spr_it2_light_242](art/fx/spr_it2_light_242.png) | 242, 464 | 61, 61 | 123×123 | 1 | add | всегда | свет |
| I208 | Холодное сияние | [spr_it2_light_479](art/fx/spr_it2_light_479.png) | 479, 80 | 76, 76 | 153×153 | 1 | add | всегда | свет |
| I209 | Холодное сияние | [spr_it2_light_659](art/fx/spr_it2_light_659.png) | 659, 133 | 68, 68 | 137×137 | 1 | add | всегда | свет |
| I210 | Свет полумесяца | [spr_it2_moon_light_436](art/fx/spr_it2_moon_light_436.png) | 436, 460 | 56, 46 | 113×101 | 1 | add | всегда | свет |
| I211 | Свет полумесяца | [spr_it2_moon_light_524](art/fx/spr_it2_moon_light_524.png) | 524, 460 | 56, 46 | 113×101 | 1 | add | всегда | свет |

## Ледяная пыль · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I212 | Ледяная пыль | [spr_it2_dust_194](art/fx/spr_it2_dust_194.png) | 194, 280 | 15, 27 | 35×39 | 1 | add | всегда | свет |
| I213 | Ледяная пыль | [spr_it2_dust_766](art/fx/spr_it2_dust_766.png) | 766, 283 | 25, 47 | 40×59 | 1 | add | всегда | свет |
| I214 | Ледяная пыль | [spr_it2_dust_111](art/fx/spr_it2_dust_111.png) | 111, 465 | 18, 43 | 43×55 | 1 | add | всегда | свет |
| I215 | Ледяная пыль | [spr_it2_dust_837](art/fx/spr_it2_dust_837.png) | 837, 469 | 25, 47 | 39×59 | 1 | add | всегда | свет |
| I216 | Ледяная пыль | [spr_it2_dust_717](art/fx/spr_it2_dust_717.png) | 717, 211 | 25, 40 | 48×52 | 1 | add | всегда | свет |
| I217 | Ледяная пыль | [spr_it2_dust_240](art/fx/spr_it2_dust_240.png) | 240, 480 | 20, 42 | 42×54 | 1 | add | всегда | свет |
| I218 | Ледяная пыль | [spr_it2_dust_714](art/fx/spr_it2_dust_714.png) | 714, 479 | 19, 39 | 40×51 | 1 | add | всегда | свет |
| I219 | Ледяная пыль | [spr_it2_dust_163](art/fx/spr_it2_dust_163.png) | 163, 502 | 21, 46 | 43×58 | 1 | add | всегда | свет |
| I220 | Ледяная пыль | [spr_it2_dust_216](art/fx/spr_it2_dust_216.png) | 216, 113 | 22, 47 | 46×59 | 1 | add | всегда | свет |
| I221 | Ледяная пыль | [spr_it2_dust_430](art/fx/spr_it2_dust_430.png) | 430, 161 | 19, 37 | 38×49 | 1 | add | всегда | свет |
| I222 | Ледяная пыль | [spr_it2_dust_524](art/fx/spr_it2_dust_524.png) | 524, 166 | 21, 45 | 33×57 | 1 | add | всегда | свет |
| I223 | Ледяная пыль | [spr_it2_dust_114](art/fx/spr_it2_dust_114.png) | 114, 404 | 20, 42 | 44×54 | 1 | add | всегда | свет |
| I224 | Ледяная пыль | [spr_it2_dust_894](art/fx/spr_it2_dust_894.png) | 894, 404 | 18, 47 | 40×59 | 1 | add | всегда | свет |
| I225 | Ледяная пыль | [spr_it2_dust_95](art/fx/spr_it2_dust_95.png) | 95, 444 | 19, 45 | 41×57 | 1 | add | всегда | свет |
| I226 | Ледяная пыль | [spr_it2_dust_850](art/fx/spr_it2_dust_850.png) | 850, 416 | 22, 37 | 36×49 | 1 | add | всегда | свет |
| I227 | Ледяная пыль | [spr_it2_dust_888](art/fx/spr_it2_dust_888.png) | 888, 388 | 20, 46 | 47×58 | 1 | add | всегда | свет |
| I228 | Ледяная пыль | [spr_it2_dust_44](art/fx/spr_it2_dust_44.png) | 44, 504 | 18, 45 | 39×57 | 1 | add | всегда | свет |

## Свет Макс · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I229 | Тёплый свет Макс | [spr_it2_warmth](art/fx/spr_it2_warmth.png) | 480, 471 | 91, 101 | 183×203 | 1 | add | instance_exists(obj_max) | свет |

## Ореолы и лучи · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I230 | Ореол арки | [spr_it2_portal_halo](art/fx/spr_it2_portal_halo.png) | 608, 75 | 106, 75 | 213×244 | 1 | add | всегда | свет |
| I231 | Ореол образца | [spr_it2_hint_halo](art/fx/spr_it2_hint_halo.png) | 364, 79 | 110, 79 | 221×221 | 1 | add | всегда | свет |
| I232 | Луч из свода | [spr_it2_ray_414](art/fx/spr_it2_ray_414.png) | 414, 0 | 114, 0 | 116×365 | 1 | add | всегда | свет |
| I233 | Луч из свода | [spr_it2_ray_424](art/fx/spr_it2_ray_424.png) | 424, 1 | 49, 0 | 53×275 | 1 | add | всегда | свет |
| I234 | Луч из свода | [spr_it2_ray_436](art/fx/spr_it2_ray_436.png) | 436, 0 | 42, 0 | 46×306 | 1 | add | всегда | свет |
| I235 | Луч из свода | [spr_it2_ray_400](art/fx/spr_it2_ray_400.png) | 400, 0 | 143, 0 | 146×402 | 1 | add | всегда | свет |
| I236 | Луч из свода | [spr_it2_ray_691](art/fx/spr_it2_ray_691.png) | 691, 0 | 194, 0 | 198×449 | 1 | add | всегда | свет |
| I237 | Луч из свода | [spr_it2_ray_703](art/fx/spr_it2_ray_703.png) | 703, 0 | 110, 0 | 114×385 | 1 | add | всегда | свет |
| I238 | Луч из свода | [spr_it2_ray_685](art/fx/spr_it2_ray_685.png) | 685, 0 | 179, 0 | 183×423 | 1 | add | всегда | свет |
| I239 | Луч из свода | [spr_it2_ray_542](art/fx/spr_it2_ray_542.png) | 542, 0 | 2, 0 | 62×331 | 1 | add | всегда | свет |
| I240 | Луч из свода | [spr_it2_ray_189](art/fx/spr_it2_ray_189.png) | 189, 0 | 120, 0 | 124×322 | 1 | add | всегда | свет |
| I241 | Луч из свода | [spr_it2_ray_853](art/fx/spr_it2_ray_853.png) | 853, 0 | 91, 0 | 95×286 | 1 | add | всегда | свет |

## Искры над залом · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I242 | Искры рун | [spr_it2_seal_motes](art/fx/spr_it2_seal_motes.png) | 360, 296 | 120, 109 | 249×241 | 1 | add | всегда | свет |
| I243 | Серебристый след | [spr_it2_mist](art/fx/spr_it2_mist.png) | 487, 222 | 0, 0 | 192×207 | 1 | add | всегда | свет |
| I244 | Грани звёзд | [spr_it2_stars](art/fx/spr_it2_stars.png) | 78, 30 | 0, 0 | 682×495 | 1 | add | всегда | свет |
| I245 | Снежная пыль | [spr_it2_floor_dust](art/fx/spr_it2_floor_dust.png) | 223, 178 | 0, 0 | 516×321 | 1 | add | всегда | свет |

## Виньетка · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I246 | Виньетка | [spr_it2_vignette](art/fx/spr_it2_vignette.png) | 0, 0 | 0, 0 | 960×540 | 1 | normal | всегда | тень |

## Читаемость силуэта · preview

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| I247 | Макс у входа | [spr_max_idle_up](references/game/spr_max_idle_up.png) | 464, 430 | 0, 0 | 32×48 | 1 | normal | instance_exists(obj_max) | игра |
