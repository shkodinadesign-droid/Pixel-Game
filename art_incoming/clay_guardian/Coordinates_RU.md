# Глиняный страж · расстановка

Комната rm_cave_arena занимает 960 × 1080 пикселей. Размер камеры 960 × 540. Отсчёт от левого верхнего угла комнаты вправо и вниз. У нижнего экрана Y начинается с 540. В GML используй мировые X и Y без дополнительных сдвигов. Найди любой ID на [интерактивной карте](preview/Map.html). Ссылка на имя спрайта открывает отдельный PNG. [Имена и опоры для импорта](assets.csv).

Колонки X и Y задают точку привязки. Опора ox, oy указывается до отражения. Верхний левый угол для обычного кадра равен (X − ox, Y − oy), для зеркального (X + ox − ширина, Y − oy). Масштаб по Y равен 1. Художественная тонировка и изменение размера уже входят в PNG. Сохрани позиции обрамления за пределами комнаты.

Контрольный момент — пробуждение, шаг 65. У C194–C196 в колонке источника стоит «игра». Это вспомогательные кадры для сверки. В игре работают obj_max_side и cave_draw_clay. Условия и координаты для движущихся элементов смотри в [ТЗ](Claude_Clay_Guardian_RU.md) и [таблице событий](game_states.csv).

Порядок следует номерам. Режим normal означает обычную отрисовку, add прибавляет свет, mul умножает на цвет маски. Для просмотра отдельных эффектов на тёмном фоне используй режим сложения.

## Дальний план · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C001 | Аркады шахты | [spr_cga_shaft](art/ground/spr_cga_shaft.png) | 0, 0 | 0, 0 | 960×540 | 1 | normal | всегда | фон |
| C002 | Подземное озеро | [spr_cga_hall](art/ground/spr_cga_hall.png) | 0, 540 | 0, 0 | 960×540 | 1 | normal | всегда | фон |

## Дальние огни · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C003 | Сиреневая дымка | [spr_cga_mist](art/fx/spr_cga_mist.png) | 119, 372 | 0, 0 | 571×688 | 1 | add | всегда | свет |
| C004 | Блики на озере | [spr_cga_river](art/fx/spr_cga_river.png) | 108, 931 | 0, 0 | 758×80 | 1 | add | всегда | свет |
| C005 | Водяная пыль | [spr_cga_spray_205](art/fx/spr_cga_spray_205.png) | 205, 951 | 30, 93 | 61×105 | 1 | add | всегда | свет |
| C006 | Водяная пыль | [spr_cga_spray_759](art/fx/spr_cga_spray_759.png) | 759, 951 | 30, 165 | 61×177 | 1 | add | всегда | свет |
| C007 | Водяная пыль | [spr_cga_spray_594](art/fx/spr_cga_spray_594.png) | 594, 951 | 38, 13 | 77×25 | 1 | add | всегда | свет |
| C008 | Водяная пыль | [spr_cga_spray_228](art/fx/spr_cga_spray_228.png) | 228, 346 | 38, 264 | 77×276 | 1 | add | всегда | свет |
| C009 | Водяная пыль | [spr_cga_spray_627](art/fx/spr_cga_spray_627.png) | 627, 444 | 30, 120 | 61×132 | 1 | add | всегда | свет |
| C010 | Водяная пыль | [spr_cga_spray_736](art/fx/spr_cga_spray_736.png) | 736, 244 | 22, 142 | 45×154 | 1 | add | всегда | свет |
| C011 | Водяная пыль | [spr_cga_spray_438](art/fx/spr_cga_spray_438.png) | 438, 408 | 30, 136 | 61×148 | 1 | add | всегда | свет |
| C012 | Пылинки в глубине | [spr_cga_dust](art/fx/spr_cga_dust.png) | 46, 54 | 0, 0 | 866×944 | 1 | add | всегда | свет |

## Архитектура и знамёна · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C013 | Колонна святилища | [spr_cga_column_01](art/new/spr_cga_column_01.png) | 73, 543 | 40, 501 | 81×501 | 1 | normal | всегда | новый |
| C014 | Колонна святилища | [spr_cga_column_02](art/new/spr_cga_column_02.png) | 883, 735 | 40, 610 | 81×610 | -1 | normal | всегда | новый |
| C015 | Знамя Хранителя | [spr_cga_flag_01](art/new/spr_cga_flag_01.png) | 77, 202 | 29, 74 | 59×74 | 1 | normal | всегда | новый |
| C016 | Знамя Хранителя | [spr_cga_flag_02](art/new/spr_cga_flag_02.png) | 884, 284 | 32, 81 | 65×81 | -1 | normal | всегда | новый |
| C017 | Колонна святилища | [spr_cga_column_03](art/new/spr_cga_column_03.png) | 106, 1020 | 40, 387 | 81×387 | 1 | normal | всегда | новый |
| C018 | Колонна святилища | [spr_cga_column_04](art/new/spr_cga_column_04.png) | 873, 1020 | 40, 387 | 81×387 | -1 | normal | всегда | новый |
| C019 | Знамя стража | [spr_cga_banner](art/new/spr_cga_banner.png) | 105, 706 | 36, 0 | 72×106 | 1 | normal | всегда | новый |
| C020 | Знамя стража | [spr_cga_banner](art/new/spr_cga_banner.png) | 873, 713 | 36, 0 | 72×106 | -1 | normal | всегда | новый |

## Подвесы и фонари · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C021 | Подвес со звёздами | [spr_cga_chain_01](art/new/spr_cga_chain_01.png) | 705, 111 | 98, 0 | 197×102 | 1 | normal | всегда | новый |
| C022 | Подвес со звёздами | [spr_cga_chain_02](art/new/spr_cga_chain_02.png) | 498, 114 | 84, 0 | 168×87 | -1 | normal | всегда | новый |
| C023 | Цепь фонаря | [spr_cga_wire_814](art/new/spr_cga_wire_814.png) | 814, 112 | 2, 0 | 5×122 | 1 | normal | всегда | новый |
| C024 | Подвесной фонарь | [spr_cga_lamp_01](art/new/spr_cga_lamp_01.png) | 814, 279 | 9, 49 | 20×49 | 1 | normal | всегда | новый |
| C025 | Цепь фонаря | [spr_cga_wire_596](art/new/spr_cga_wire_596.png) | 596, 110 | 2, 0 | 5×90 | 1 | normal | всегда | новый |
| C026 | Подвесной фонарь | [spr_cga_lamp_02](art/new/spr_cga_lamp_02.png) | 596, 226 | 7, 35 | 14×35 | 1 | normal | всегда | новый |
| C027 | Цепь фонаря | [spr_cga_wire_329](art/new/spr_cga_wire_329.png) | 329, 17 | 2, 0 | 5×66 | 1 | normal | всегда | новый |
| C028 | Подвесной фонарь | [spr_cga_lamp_03](art/new/spr_cga_lamp_03.png) | 329, 117 | 7, 39 | 15×39 | 1 | normal | всегда | новый |
| C029 | Цепь фонаря | [spr_cga_wire_367](art/new/spr_cga_wire_367.png) | 367, 21 | 2, 0 | 5×170 | 1 | normal | всегда | новый |
| C030 | Подвесной фонарь | [spr_cga_lamp_04](art/new/spr_cga_lamp_04.png) | 367, 232 | 9, 49 | 19×49 | 1 | normal | всегда | новый |
| C031 | Цепь фонаря | [spr_cga_wire_114](art/new/spr_cga_wire_114.png) | 114, 275 | 2, 0 | 5×90 | 1 | normal | всегда | новый |
| C032 | Подвесной фонарь | [spr_cga_lamp_05](art/new/spr_cga_lamp_05.png) | 114, 405 | 9, 46 | 18×46 | 1 | normal | всегда | новый |
| C033 | Цепь фонаря | [spr_cga_wire_888](art/new/spr_cga_wire_888.png) | 888, 289 | 2, 0 | 5×170 | 1 | normal | всегда | новый |
| C034 | Подвесной фонарь | [spr_cga_lamp_06](art/new/spr_cga_lamp_06.png) | 888, 494 | 8, 42 | 17×42 | 1 | normal | всегда | новый |
| C035 | Цепь фонаря | [spr_cga_wire_344](art/new/spr_cga_wire_344.png) | 344, 547 | 2, 0 | 5×146 | 1 | normal | всегда | новый |
| C036 | Подвесной фонарь | [spr_cga_lamp_07](art/new/spr_cga_lamp_07.png) | 344, 745 | 10, 55 | 22×55 | 1 | normal | всегда | новый |
| C037 | Цепь фонаря | [spr_cga_wire_250](art/new/spr_cga_wire_250.png) | 250, 548 | 2, 0 | 5×226 | 1 | normal | всегда | новый |
| C038 | Подвесной фонарь | [spr_cga_lamp_08](art/new/spr_cga_lamp_08.png) | 250, 812 | 8, 43 | 17×44 | 1 | normal | всегда | новый |
| C039 | Цепь фонаря | [spr_cga_wire_294](art/new/spr_cga_wire_294.png) | 294, 550 | 2, 0 | 5×130 | 1 | normal | всегда | новый |
| C040 | Подвесной фонарь | [spr_cga_lamp_09](art/new/spr_cga_lamp_09.png) | 294, 702 | 5, 28 | 11×28 | 1 | normal | всегда | новый |
| C041 | Подвес со звёздами | [spr_cga_chain_03](art/new/spr_cga_chain_03.png) | 198, 585 | 86, 0 | 172×89 | -1 | normal | всегда | новый |
| C042 | Цепь фонаря | [spr_cga_wire_676](art/new/spr_cga_wire_676.png) | 676, 550 | 2, 0 | 5×138 | 1 | normal | всегда | новый |
| C043 | Подвесной фонарь | [spr_cga_lamp_10](art/new/spr_cga_lamp_10.png) | 676, 724 | 8, 45 | 18×45 | 1 | normal | всегда | новый |

## Стены и проходы · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C044 | Потолок шахты | [spr_cga_roof](art/ground/spr_cga_roof.png) | 0, 0 | 0, 0 | 960×24 | 1 | normal | всегда | кладка |
| C045 | Перекрытие с лазом справа | [spr_cga_divide](art/ground/spr_cga_divide.png) | 0, 540 | 0, 0 | 760×24 | 1 | normal | всегда | кладка |
| C046 | Шахта · слева | [spr_cga_left_hi](art/ground/spr_cga_left_hi.png) | 0, 24 | 0, 0 | 32×516 | 1 | normal | всегда | кладка |
| C047 | Арена · слева | [spr_cga_left_lo](art/ground/spr_cga_left_lo.png) | 0, 564 | 0, 0 | 32×376 | 1 | normal | всегда | кладка |
| C048 | Камень над выходом | [spr_cga_right_hi](art/ground/spr_cga_right_hi.png) | 928, 24 | 0, 0 | 32×24 | 1 | normal | всегда | кладка |
| C049 | Стена справа | [spr_cga_right_lo](art/ground/spr_cga_right_lo.png) | 928, 108 | 0, 0 | 32×912 | 1 | normal | всегда | кладка |
| C050 | Пол арены | [spr_cga_floor](art/ground/spr_cga_floor.png) | 0, 1020 | 0, 0 | 960×60 | 1 | normal | всегда | кладка |
| C051 | Входная плита | [spr_cga_slab](art/ground/spr_cga_slab.png) | 0, 940 | 0, 0 | 32×80 | 1 | normal | slab существует, высота по slab.y2 | кладка |
| C052 | Плита выхода | [spr_cga_exit](art/ground/spr_cga_exit.png) | 928, 48 | 0, 0 | 32×60 | 1 | normal | instance_exists(exit_block) | кладка |

## Свод и корни · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C053 | Свод с аметистами | [spr_cga_vault_01](art/new/spr_cga_vault_01.png) | 49, -15 | 94, 0 | 189×123 | 1 | normal | всегда | новый |
| C054 | Свод с аметистами | [spr_cga_vault_02](art/new/spr_cga_vault_02.png) | 209, -31 | 86, 0 | 171×111 | -1 | normal | всегда | новый |
| C055 | Свод с аметистами | [spr_cga_vault_03](art/new/spr_cga_vault_03.png) | 350, -17 | 70, 0 | 140×91 | 1 | normal | всегда | новый |
| C056 | Свод с аметистами | [spr_cga_vault_04](art/new/spr_cga_vault_04.png) | 450, -34 | 65, 0 | 130×84 | -1 | normal | всегда | новый |
| C057 | Свод с аметистами | [spr_cga_vault_05](art/new/spr_cga_vault_05.png) | 589, -46 | 65, 0 | 130×84 | 1 | normal | всегда | новый |
| C058 | Свод с аметистами | [spr_cga_vault_06](art/new/spr_cga_vault_06.png) | 725, -29 | 66, 0 | 131×85 | -1 | normal | всегда | новый |
| C059 | Свод с аметистами | [spr_cga_vault_07](art/new/spr_cga_vault_07.png) | 869, -28 | 78, 0 | 157×102 | 1 | normal | всегда | новый |
| C060 | Свод с аметистами | [spr_cga_vault_08](art/new/spr_cga_vault_08.png) | 952, -32 | 69, 0 | 139×90 | 1 | normal | всегда | новый |
| C061 | Свод с аметистами | [spr_cga_vault_09](art/new/spr_cga_vault_09.png) | 41, 546 | 115, 0 | 230×150 | -1 | normal | всегда | новый |
| C062 | Свод с аметистами | [spr_cga_vault_10](art/new/spr_cga_vault_10.png) | 225, 551 | 77, 0 | 153×99 | -1 | normal | всегда | новый |
| C063 | Свод с аметистами | [spr_cga_vault_11](art/new/spr_cga_vault_11.png) | 405, 551 | 91, 0 | 182×118 | 1 | normal | всегда | новый |
| C064 | Свод с аметистами | [spr_cga_vault_12](art/new/spr_cga_vault_12.png) | 565, 553 | 70, 0 | 140×91 | -1 | normal | всегда | новый |
| C065 | Свод с аметистами | [spr_cga_vault_13](art/new/spr_cga_vault_13.png) | 697, 552 | 69, 0 | 139×90 | 1 | normal | всегда | новый |
| C066 | Корни со светящимися цветами | [spr_cga_roots_01](art/new/spr_cga_roots_01.png) | 37, 8 | 89, 0 | 180×148 | -1 | normal | всегда | новый |
| C067 | Сталактиты с колокольчиками | [spr_cga_bells_01](art/new/spr_cga_bells_01.png) | 243, 9 | 43, 0 | 86×68 | 1 | normal | всегда | новый |
| C068 | Корни со светящимися цветами | [spr_cga_roots_02](art/new/spr_cga_roots_02.png) | 919, -11 | 47, 0 | 94×77 | 1 | normal | всегда | новый |
| C069 | Корни со светящимися цветами | [spr_cga_roots_03](art/new/spr_cga_roots_03.png) | 53, 548 | 95, 0 | 191×157 | -1 | normal | всегда | новый |
| C070 | Сталактиты с колокольчиками | [spr_cga_bells_02](art/new/spr_cga_bells_02.png) | 371, 555 | 40, 0 | 80×63 | 1 | normal | всегда | новый |
| C071 | Корни со светящимися цветами | [spr_cga_roots_04](art/new/spr_cga_roots_04.png) | 704, 546 | 61, 0 | 123×101 | 1 | normal | всегда | новый |
| C072 | Корни со светящимися цветами | [spr_cga_roots_05](art/new/spr_cga_roots_05.png) | 946, 120 | 71, 0 | 142×117 | 1 | normal | всегда | новый |
| C073 | Корни со светящимися цветами | [spr_cga_roots_06](art/new/spr_cga_roots_06.png) | 39, 296 | 53, 0 | 106×87 | -1 | normal | всегда | новый |
| C074 | Двойной сталактит | [spr_cga_cave_stal_b_01](art/variants/spr_cga_cave_stal_b_01.png) | 170, 564 | 22, 0 | 44×49 | 1 | normal | всегда | вариант из игры |
| C075 | Корень | [spr_cga_cave_root_a_01](art/variants/spr_cga_cave_root_a_01.png) | 300, 564 | 20, 0 | 40×66 | 1 | normal | всегда | вариант из игры |
| C076 | Короткий сталактит | [spr_cga_cave_stal_c_01](art/variants/spr_cga_cave_stal_c_01.png) | 470, 564 | 18, 0 | 36×32 | 1 | normal | всегда | вариант из игры |
| C077 | Мох | [spr_cga_moss](art/variants/spr_cga_moss.png) | 640, 564 | 24, 0 | 49×46 | 1 | normal | всегда | вариант из игры |
| C078 | Длинный сталактит | [spr_cga_cave_stal_a_01](art/variants/spr_cga_cave_stal_a_01.png) | 150, 24 | 19, 0 | 39×48 | 1 | normal | всегда | вариант из игры |
| C079 | Корень | [spr_cga_cave_root_a_02](art/variants/spr_cga_cave_root_a_02.png) | 520, 24 | 20, 0 | 40×66 | 1 | normal | всегда | вариант из игры |
| C080 | Лиловые грибы | [spr_cga_cave_mush_b_01](art/variants/spr_cga_cave_mush_b_01.png) | 120, 540 | 16, 28 | 33×28 | 1 | normal | всегда | вариант из игры |
| C081 | Мох | [spr_cga_moss](art/variants/spr_cga_moss.png) | 300, 540 | 24, 0 | 49×46 | 1 | normal | всегда | вариант из игры |
| C082 | Камень | [spr_cga_cave_rock_small_01](art/variants/spr_cga_cave_rock_small_01.png) | 300, 540 | 14, 20 | 29×20 | -1 | normal | всегда | вариант из игры |
| C083 | Кромка перекрытия | [spr_cga_lip](art/new/spr_cga_lip.png) | 32, 540 | 0, 0 | 727×7 | 1 | normal | всегда | новый |

## Луч, водопады и самоцветы · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C084 | Лунный свет в шахте | [spr_cga_moon](art/fx/spr_cga_moon.png) | 553, 22 | 209, 1 | 230×422 | 1 | add | всегда | свет |
| C085 | Свет за мостом | [spr_cga_reflex](art/fx/spr_cga_reflex.png) | 680, 131 | 0, 0 | 91×316 | 1 | add | всегда | свет |
| C086 | Ореол трещины | [spr_cga_breach](art/fx/spr_cga_breach.png) | 555, 42 | 222, 42 | 303×393 | 1 | add | всегда | свет |
| C087 | Пыльца в луче | [spr_cga_dust_moon](art/fx/spr_cga_dust_moon.png) | 153, 48 | 0, 0 | 622×505 | 1 | add | всегда | свет |
| C088 | Струя водопада | [spr_cga_falls_229](art/fx/spr_cga_falls_229.png) | 225, 224 | 0, 0 | 9×61 | 1 | add | всегда | свет |
| C089 | Струя водопада | [spr_cga_falls_434](art/fx/spr_cga_falls_434.png) | 430, 355 | 0, 0 | 8×67 | 1 | add | всегда | свет |
| C090 | Струя водопада | [spr_cga_falls_735](art/fx/spr_cga_falls_735.png) | 731, 179 | 0, 0 | 9×57 | 1 | add | всегда | свет |
| C091 | Струя водопада | [spr_cga_falls_622](art/fx/spr_cga_falls_622.png) | 618, 401 | 0, 0 | 9×52 | 1 | add | всегда | свет |
| C092 | Струя водопада | [spr_cga_falls_205](art/fx/spr_cga_falls_205.png) | 201, 881 | 0, 0 | 9×58 | 1 | add | всегда | свет |
| C093 | Струя водопада | [spr_cga_falls_760](art/fx/spr_cga_falls_760.png) | 756, 802 | 0, 0 | 8×55 | 1 | add | всегда | свет |
| C094 | Брызги у воды | [spr_cga_ripple_205](art/fx/spr_cga_ripple_205.png) | 205, 951 | 51, 30 | 103×61 | 1 | add | всегда | свет |
| C095 | Брызги у воды | [spr_cga_ripple_591](art/fx/spr_cga_ripple_591.png) | 591, 953 | 51, 30 | 103×61 | 1 | add | всегда | свет |
| C096 | Брызги у воды | [spr_cga_ripple_756](art/fx/spr_cga_ripple_756.png) | 756, 951 | 51, 30 | 103×61 | 1 | add | всегда | свет |
| C097 | Брызги у воды | [spr_cga_ripple_326](art/fx/spr_cga_ripple_326.png) | 326, 953 | 51, 30 | 103×61 | 1 | add | всегда | свет |
| C098 | Далёкие огни | [spr_cga_farfires](art/fx/spr_cga_farfires.png) | 92, 131 | 0, 0 | 759×781 | 1 | add | всегда | свет |
| C099 | Свет в корнях | [spr_cga_roots_glow](art/fx/spr_cga_roots_glow.png) | 0, 27 | 0, 0 | 769×638 | 1 | add | всегда | свет |
| C100 | Свет за стражем | [spr_cga_guard_amber](art/fx/spr_cga_guard_amber.png) | 474, 950 | 86, 86 | 173×173 | 1 | add | позиция стража | свет |
| C101 | Свет за Макс | [spr_cga_max_amber](art/fx/spr_cga_max_amber.png) | 294, 992 | 68, 57 | 137×115 | 1 | add | фонарь Макс | свет |
| C102 | Золотая пыль над ареной | [spr_cga_shards](art/fx/spr_cga_shards.png) | 422, 853 | 0, 0 | 108×117 | 1 | add | всегда | свет |

## Печать стража · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C103 | Тень печати | [spr_cga_seal_shadow](art/fx/spr_cga_seal_shadow.png) | 480, 763 | 190, 192 | 381×385 | 1 | normal | всегда | тень |
| C104 | Янтарный ореол | [spr_cga_seal_halo](art/fx/spr_cga_seal_halo.png) | 480, 763 | 165, 176 | 331×353 | 1 | add | всегда | свет |
| C105 | Кольцо рун | [spr_cga_seal_runes](art/fx/spr_cga_seal_runes.png) | 480, 763 | 114, 114 | 229×229 | 1 | add | всегда | свет |
| C106 | Глиняная печать | [spr_cga_seal](art/new/spr_cga_seal.png) | 480, 824 | 61, 122 | 122×122 | 1 | normal | всегда | новый |
| C107 | Сияние спирали | [spr_cga_seal_glow](art/fx/spr_cga_seal_glow.png) | 480, 763 | 82, 81 | 164×147 | 1 | add | всегда | свет |
| C108 | Искры вокруг печати | [spr_cga_seal_stars](art/fx/spr_cga_seal_stars.png) | 480, 763 | 124, 110 | 240×233 | 1 | add | всегда | свет |
| C109 | След золотых искр | [spr_cga_seal_trail](art/fx/spr_cga_seal_trail.png) | 452, 840 | 0, 0 | 63×123 | 1 | add | всегда | свет |

## Уступы и опоры · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C110 | Уступ M1 | [spr_cga_ledge_m1](art/ground/spr_cga_ledge_m1.png) | 400, 900 | 0, 3 | 100×28 | 1 | normal | всегда | кладка |
| C111 | Уступ M2 | [spr_cga_ledge_m2](art/ground/spr_cga_ledge_m2.png) | 560, 828 | 0, 3 | 100×28 | 1 | normal | всегда | кладка |
| C112 | Опора с самоцветом | [spr_cga_brace_small](art/new/spr_cga_brace_small.png) | 745, 771 | 31, 0 | 62×34 | 1 | normal | всегда | новый |
| C113 | Уступ M3 | [spr_cga_ledge_m3](art/ground/spr_cga_ledge_m3.png) | 700, 756 | 0, 3 | 90×28 | 1 | normal | всегда | кладка |
| C114 | Уступ M4 | [spr_cga_ledge_m4](art/ground/spr_cga_ledge_m4.png) | 820, 684 | 0, 3 | 108×28 | 1 | normal | всегда | кладка |
| C115 | Опора с самоцветом | [spr_cga_brace_small](art/new/spr_cga_brace_small.png) | 800, 627 | 31, 0 | 62×34 | 1 | normal | всегда | новый |
| C116 | Уступ S1 | [spr_cga_ledge_s1](art/ground/spr_cga_ledge_s1.png) | 760, 612 | 0, 3 | 80×28 | 1 | normal | всегда | кладка |
| C117 | Опора с самоцветом | [spr_cga_brace_small](art/new/spr_cga_brace_small.png) | 620, 483 | 31, 0 | 62×34 | 1 | normal | всегда | новый |
| C118 | Уступ U1 | [spr_cga_ledge_u1](art/ground/spr_cga_ledge_u1.png) | 560, 468 | 0, 3 | 120×28 | 1 | normal | всегда | кладка |
| C119 | Уступ U2 | [spr_cga_ledge_u2](art/ground/spr_cga_ledge_u2.png) | 400, 396 | 0, 3 | 100×28 | 1 | normal | всегда | кладка |
| C120 | Опора с самоцветом | [spr_cga_brace_small](art/new/spr_cga_brace_small.png) | 290, 339 | 31, 0 | 62×34 | 1 | normal | всегда | новый |
| C121 | Уступ U3 | [spr_cga_ledge_u3](art/ground/spr_cga_ledge_u3.png) | 240, 324 | 0, 3 | 100×28 | 1 | normal | всегда | кладка |
| C122 | Уступ U4 | [spr_cga_ledge_u4](art/ground/spr_cga_ledge_u4.png) | 80, 252 | 0, 3 | 100×28 | 1 | normal | всегда | кладка |
| C123 | Опора с самоцветом | [spr_cga_brace_small](art/new/spr_cga_brace_small.png) | 290, 195 | 31, 0 | 62×34 | 1 | normal | всегда | новый |
| C124 | Уступ U5 | [spr_cga_ledge_u5](art/ground/spr_cga_ledge_u5.png) | 240, 180 | 0, 3 | 100×28 | 1 | normal | всегда | кладка |
| C125 | Опора с самоцветом | [spr_cga_brace_large](art/new/spr_cga_brace_large.png) | 462, 121 | 39, 0 | 78×43 | 1 | normal | всегда | новый |
| C126 | Опора с самоцветом | [spr_cga_brace_large](art/new/spr_cga_brace_large.png) | 704, 121 | 39, 0 | 78×43 | 1 | normal | всегда | новый |
| C127 | Опора с самоцветом | [spr_cga_brace_large](art/new/spr_cga_brace_large.png) | 884, 121 | 39, 0 | 78×43 | 1 | normal | всегда | новый |
| C128 | Уступ SUMMIT | [spr_cga_ledge_summit](art/ground/spr_cga_ledge_summit.png) | 400, 108 | 0, 3 | 528×28 | 1 | normal | всегда | кладка |

## Медальоны и ворота · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C129 | Оковка входа | [spr_cga_west_trim](art/ground/spr_cga_west_trim.png) | 0, 940 | 0, 0 | 32×80 | 1 | normal | slab существует, высота по slab.y2 | кладка |
| C130 | Медальон со спиралью | [spr_cga_spiral](art/new/spr_cga_spiral.png) | 16, 991 | 11, 24 | 23×24 | 1 | normal | вход полностью закрыт | новый |
| C131 | Свет медальона | [spr_cga_amber_lock](art/fx/spr_cga_amber_lock.png) | 16, 980 | 16, 35 | 52×71 | 1 | add | вход полностью закрыт | свет |
| C132 | Оковка выхода | [spr_cga_east_trim](art/ground/spr_cga_east_trim.png) | 928, 48 | 0, 0 | 32×60 | 1 | normal | instance_exists(exit_block) | кладка |
| C133 | Медальон со спиралью | [spr_cga_spiral](art/new/spr_cga_spiral.png) | 944, 89 | 11, 24 | 23×24 | 1 | normal | instance_exists(exit_block) | новый |
| C134 | Свет медальона | [spr_cga_frost_lock](art/fx/spr_cga_frost_lock.png) | 944, 78 | 35, 35 | 51×71 | 1 | add | instance_exists(exit_block) | свет |

## Камни, растения и жаровни · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C135 | Большие сталагмиты | [spr_cga_cave_stalag_big_01](art/variants/spr_cga_cave_stalag_big_01.png) | 42, 540 | 36, 83 | 73×83 | 1 | normal | всегда | вариант из игры |
| C136 | Скалы и папоротник | [spr_cga_fern_01](art/new/spr_cga_fern_01.png) | 62, 540 | 50, 85 | 101×85 | 1 | normal | всегда | новый |
| C137 | Аметист | [spr_cga_jewel_01](art/new/spr_cga_jewel_01.png) | 85, 540 | 17, 34 | 34×34 | -1 | normal | всегда | новый |
| C138 | Камень | [spr_cga_cave_rock_small_02](art/variants/spr_cga_cave_rock_small_02.png) | 143, 540 | 16, 23 | 32×23 | 1 | normal | всегда | вариант из игры |
| C139 | Голубые грибы | [spr_cga_shroom_01](art/new/spr_cga_shroom_01.png) | 159, 540 | 13, 23 | 27×23 | 1 | normal | всегда | новый |
| C140 | Малые сталагмиты | [spr_cga_cave_stalag_small_01](art/variants/spr_cga_cave_stalag_small_01.png) | 336, 540 | 19, 41 | 38×41 | 1 | normal | всегда | вариант из игры |
| C141 | Скалы и папоротник | [spr_cga_fern_02](art/new/spr_cga_fern_02.png) | 347, 540 | 28, 47 | 56×47 | -1 | normal | всегда | новый |
| C142 | Камень | [spr_cga_cave_rock_small_03](art/variants/spr_cga_cave_rock_small_03.png) | 369, 540 | 11, 15 | 22×15 | 1 | normal | всегда | вариант из игры |
| C143 | Свечи | [spr_cga_candles_01](art/new/spr_cga_candles_01.png) | 386, 540 | 12, 22 | 24×22 | 1 | normal | всегда | новый |
| C144 | Скалы и папоротник | [spr_cga_fern_03](art/new/spr_cga_fern_03.png) | 689, 540 | 30, 52 | 62×52 | 1 | normal | всегда | новый |
| C145 | Аметист | [spr_cga_jewel_02](art/new/spr_cga_jewel_02.png) | 713, 540 | 14, 29 | 29×29 | -1 | normal | всегда | новый |
| C146 | Голубые грибы | [spr_cga_shroom_02](art/new/spr_cga_shroom_02.png) | 665, 540 | 15, 25 | 30×25 | -1 | normal | всегда | новый |
| C147 | Крупный валун | [spr_cga_cave_rock_big_01](art/variants/spr_cga_cave_rock_big_01.png) | 76, 1020 | 28, 43 | 56×43 | 1 | normal | всегда | вариант из игры |
| C148 | Большие сталагмиты | [spr_cga_cave_stalag_big_02](art/variants/spr_cga_cave_stalag_big_02.png) | 133, 1020 | 42, 97 | 85×97 | 1 | normal | всегда | вариант из игры |
| C149 | Скалы и папоротник | [spr_cga_fern_04](art/new/spr_cga_fern_04.png) | 109, 1020 | 61, 104 | 123×104 | 1 | normal | всегда | новый |
| C150 | Скалы и папоротник | [spr_cga_fern_05](art/new/spr_cga_fern_05.png) | 186, 1020 | 41, 69 | 82×69 | -1 | normal | всегда | новый |
| C151 | Камень | [spr_cga_cave_rock_small_04](art/variants/spr_cga_cave_rock_small_04.png) | 219, 1020 | 18, 26 | 36×26 | 1 | normal | всегда | вариант из игры |
| C152 | Камень | [spr_cga_cave_rock_small_05](art/variants/spr_cga_cave_rock_small_05.png) | 328, 1020 | 9, 13 | 18×13 | 1 | normal | всегда | вариант из игры |
| C153 | Большие сталагмиты | [spr_cga_cave_stalag_big_03](art/variants/spr_cga_cave_stalag_big_03.png) | 895, 1020 | 46, 105 | 93×105 | 1 | normal | всегда | вариант из игры |
| C154 | Скалы и папоротник | [spr_cga_fern_06](art/new/spr_cga_fern_06.png) | 881, 1020 | 58, 99 | 117×99 | -1 | normal | всегда | новый |
| C155 | Крупный валун | [spr_cga_cave_rock_big_02](art/variants/spr_cga_cave_rock_big_02.png) | 792, 1020 | 26, 40 | 52×40 | -1 | normal | всегда | вариант из игры |
| C156 | Скалы и папоротник | [spr_cga_fern_07](art/new/spr_cga_fern_07.png) | 758, 1020 | 50, 85 | 101×85 | 1 | normal | всегда | новый |
| C157 | Камень | [spr_cga_cave_rock_small_06](art/variants/spr_cga_cave_rock_small_06.png) | 690, 1020 | 13, 19 | 27×19 | 1 | normal | всегда | вариант из игры |
| C158 | Скалы и папоротник | [spr_cga_fern_08](art/new/spr_cga_fern_08.png) | 645, 1020 | 24, 41 | 48×41 | -1 | normal | всегда | новый |
| C159 | Жаровня со спиралью | [spr_cga_fire](art/new/spr_cga_fire.png) | 147, 1020 | 24, 102 | 49×102 | 1 | normal | всегда | новый |
| C160 | Жаровня со спиралью | [spr_cga_fire](art/new/spr_cga_fire.png) | 800, 1020 | 24, 102 | 49×102 | -1 | normal | всегда | новый |
| C161 | Янтарная друза | [spr_cga_amber_01](art/new/spr_cga_amber_01.png) | 111, 1020 | 19, 33 | 39×33 | -1 | normal | всегда | новый |
| C162 | Сосуды с ростком | [spr_cga_pots_01](art/new/spr_cga_pots_01.png) | 193, 1020 | 24, 40 | 48×40 | 1 | normal | всегда | новый |
| C163 | Свечи | [spr_cga_candles_02](art/new/spr_cga_candles_02.png) | 226, 1020 | 10, 18 | 20×18 | 1 | normal | всегда | новый |
| C164 | Голубые грибы | [spr_cga_shroom_03](art/new/spr_cga_shroom_03.png) | 718, 1020 | 13, 22 | 27×22 | -1 | normal | всегда | новый |
| C165 | Свечи | [spr_cga_candles_03](art/new/spr_cga_candles_03.png) | 759, 1020 | 15, 27 | 30×27 | 1 | normal | всегда | новый |
| C166 | Аметист | [spr_cga_jewel_03](art/new/spr_cga_jewel_03.png) | 849, 1020 | 15, 30 | 30×30 | 1 | normal | всегда | новый |
| C167 | Малые грибы | [spr_cga_cave_mush_c_01](art/variants/spr_cga_cave_mush_c_01.png) | 670, 1020 | 10, 13 | 20×13 | 1 | normal | всегда | вариант из игры |
| C168 | Лиловые грибы | [spr_cga_cave_mush_b_02](art/variants/spr_cga_cave_mush_b_02.png) | 70, 1020 | 16, 28 | 33×28 | 1 | normal | всегда | вариант из игры |
| C169 | Череп | [spr_cga_cave_skull_01](art/variants/spr_cga_cave_skull_01.png) | 250, 1020 | 12, 21 | 24×21 | 1 | normal | всегда | вариант из игры |
| C170 | Крупный кристалл | [spr_cga_cave_crystal_big_01](art/variants/spr_cga_cave_crystal_big_01.png) | 880, 1020 | 28, 44 | 56×44 | 1 | normal | всегда | вариант из игры |
| C171 | Малые грибы | [spr_cga_cave_mush_c_02](art/variants/spr_cga_cave_mush_c_02.png) | 820, 1020 | 14, 18 | 28×18 | 1 | normal | всегда | вариант из игры |
| C172 | Отсвет у пола | [spr_cga_pool_721](art/fx/spr_cga_pool_721.png) | 721, 1018 | 63, 31 | 127×63 | 1 | add | всегда | свет |
| C173 | Отсвет у пола | [spr_cga_pool_812](art/fx/spr_cga_pool_812.png) | 812, 1018 | 82, 31 | 165×63 | 1 | add | всегда | свет |
| C174 | Отсвет у пола | [spr_cga_pool_872](art/fx/spr_cga_pool_872.png) | 872, 1018 | 67, 31 | 135×63 | 1 | add | всегда | свет |
| C175 | Отсвет у пола | [spr_cga_pool_475](art/fx/spr_cga_pool_475.png) | 475, 1018 | 95, 31 | 191×63 | 1 | add | позиция стража | свет |
| C176 | Отсвет у пола | [spr_cga_pool_291](art/fx/spr_cga_pool_291.png) | 291, 1018 | 81, 31 | 163×63 | 1 | add | фонарь Макс и опора | свет |
| C177 | Отсвет у пола | [spr_cga_pool_185](art/fx/spr_cga_pool_185.png) | 185, 1018 | 75, 31 | 151×63 | 1 | add | всегда | свет |
| C178 | Отсвет у пола | [spr_cga_pool_139](art/fx/spr_cga_pool_139.png) | 139, 1018 | 65, 31 | 131×63 | 1 | add | всегда | свет |
| C179 | Контактная тень Макс | [spr_cga_shadow_max](art/fx/spr_cga_shadow_max.png) | 291, 1019 | 16, 3 | 33×7 | 1 | normal | Макс на опоре | тень |
| C180 | Контактная тень стража | [spr_cga_shadow_guardian](art/fx/spr_cga_shadow_guardian.png) | 480, 1019 | 43, 3 | 87×7 | 1 | normal | позиция стража | тень |
| C181 | Контактная тень | [spr_cga_shadow_110](art/fx/spr_cga_shadow_110.png) | 110, 1019 | 29, 3 | 59×7 | 1 | normal | всегда | тень |
| C182 | Контактная тень | [spr_cga_shadow_799](art/fx/spr_cga_shadow_799.png) | 799, 1019 | 28, 3 | 57×7 | 1 | normal | всегда | тень |
| C183 | Контактная тень | [spr_cga_shadow_194](art/fx/spr_cga_shadow_194.png) | 194, 1019 | 31, 3 | 63×7 | 1 | normal | всегда | тень |
| C184 | Контактная тень | [spr_cga_shadow_881](art/fx/spr_cga_shadow_881.png) | 881, 1019 | 47, 3 | 95×7 | 1 | normal | всегда | тень |
| C185 | Контактная тень | [spr_cga_shadow_249](art/fx/spr_cga_shadow_249.png) | 249, 1019 | 12, 3 | 25×7 | 1 | normal | всегда | тень |

## Ближний план · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C186 | Скалы и папоротник | [spr_cga_fern_09](art/new/spr_cga_fern_09.png) | 14, 1113 | 57, 96 | 114×96 | -1 | normal | всегда | новый |
| C187 | Большие сталагмиты | [spr_cga_cave_stalag_big_04](art/variants/spr_cga_cave_stalag_big_04.png) | 83, 1110 | 35, 79 | 70×79 | 1 | normal | всегда | вариант из игры |
| C188 | Скалы и папоротник | [spr_cga_fern_10](art/new/spr_cga_fern_10.png) | 121, 1103 | 44, 76 | 90×76 | 1 | normal | всегда | новый |
| C189 | Скалы и папоротник | [spr_cga_fern_11](art/new/spr_cga_fern_11.png) | 919, 1112 | 52, 88 | 105×88 | 1 | normal | всегда | новый |
| C190 | Скалы и папоротник | [spr_cga_fern_12](art/new/spr_cga_fern_12.png) | 853, 1101 | 52, 88 | 105×88 | -1 | normal | всегда | новый |
| C191 | Большие сталагмиты | [spr_cga_cave_stalag_big_05](art/variants/spr_cga_cave_stalag_big_05.png) | 960, 1100 | 37, 84 | 74×84 | 1 | normal | всегда | вариант из игры |
| C192 | Аметист | [spr_cga_jewel_04](art/new/spr_cga_jewel_04.png) | 900, 1087 | 18, 36 | 36×36 | 1 | normal | всегда | новый |
| C193 | Голубые грибы | [spr_cga_shroom_04](art/new/spr_cga_shroom_04.png) | 56, 1072 | 12, 20 | 24×20 | 1 | normal | всегда | новый |

## Макс · obj_max_side

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C194 | Фонарь на поясе | [belt_preview](references/belt_preview.png) | 285, 1005 | 2, 3 | 5×7 | 1 | normal | фонарь Макс | игра |
| C195 | Макс перед диалогом | [spr_max_idle_right](references/spr_max_idle_right.png) | 275, 973 | 0, 0 | 32×48 | 1 | normal | позиция Макс | игра |

## Глиняный страж · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C196 | Пробуждение стража | [spr_clay_guardian_3](references/spr_clay_guardian_3.png) | 480, 1020 | 51, 93 | 100×100 | 1 | normal | позиция стража | игра |

## Свет фонарей · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C197 | Свет фонаря | [spr_cga_lamp_light_814](art/fx/spr_cga_lamp_light_814.png) | 814, 262 | 83, 83 | 167×167 | 1 | add | всегда | свет |
| C198 | Свет фонаря | [spr_cga_lamp_light_596](art/fx/spr_cga_lamp_light_596.png) | 596, 214 | 59, 59 | 119×119 | 1 | add | всегда | свет |
| C199 | Свет фонаря | [spr_cga_lamp_light_329](art/fx/spr_cga_lamp_light_329.png) | 329, 104 | 66, 66 | 133×133 | 1 | add | всегда | свет |
| C200 | Свет фонаря | [spr_cga_lamp_light_367](art/fx/spr_cga_lamp_light_367.png) | 367, 215 | 82, 82 | 165×165 | 1 | add | всегда | свет |
| C201 | Свет фонаря | [spr_cga_lamp_light_114](art/fx/spr_cga_lamp_light_114.png) | 114, 389 | 79, 79 | 159×159 | 1 | add | всегда | свет |
| C202 | Свет фонаря | [spr_cga_lamp_light_888](art/fx/spr_cga_lamp_light_888.png) | 888, 480 | 71, 71 | 143×143 | 1 | add | всегда | свет |
| C203 | Свет фонаря | [spr_cga_lamp_light_344](art/fx/spr_cga_lamp_light_344.png) | 344, 726 | 94, 94 | 189×189 | 1 | add | всегда | свет |
| C204 | Свет фонаря | [spr_cga_lamp_light_250](art/fx/spr_cga_lamp_light_250.png) | 250, 797 | 74, 74 | 149×149 | 1 | add | всегда | свет |
| C205 | Свет фонаря | [spr_cga_lamp_light_294](art/fx/spr_cga_lamp_light_294.png) | 294, 692 | 48, 48 | 97×97 | 1 | add | всегда | свет |
| C206 | Свет фонаря | [spr_cga_lamp_light_676](art/fx/spr_cga_lamp_light_676.png) | 676, 709 | 76, 76 | 153×153 | 1 | add | всегда | свет |

## Свечение и искры · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C207 | Свет · левая жаровня | [spr_cga_light_147](art/fx/spr_cga_light_147.png) | 147, 944 | 102, 102 | 205×205 | 1 | add | всегда | свет |
| C208 | Свет · правая жаровня | [spr_cga_light_799](art/fx/spr_cga_light_799.png) | 799, 945 | 92, 92 | 185×185 | 1 | add | всегда | свет |
| C209 | Свет · большой кристалл | [spr_cga_light_880](art/fx/spr_cga_light_880.png) | 880, 996 | 70, 70 | 141×141 | 1 | add | всегда | свет |
| C210 | Свет · голубые грибы | [spr_cga_light_721](art/fx/spr_cga_light_721.png) | 721, 1006 | 36, 36 | 73×73 | 1 | add | всегда | свет |
| C211 | Свет · свечи справа | [spr_cga_light_760](art/fx/spr_cga_light_760.png) | 760, 1006 | 40, 40 | 81×81 | 1 | add | всегда | свет |
| C212 | Свет · янтарь | [spr_cga_light_109](art/fx/spr_cga_light_109.png) | 109, 1001 | 45, 45 | 91×91 | 1 | add | всегда | свет |
| C213 | Свет · свечи слева | [spr_cga_light_227](art/fx/spr_cga_light_227.png) | 227, 1006 | 33, 33 | 67×67 | 1 | add | всегда | свет |
| C214 | Свет · фонарь Макс | [spr_cga_light_285](art/fx/spr_cga_light_285.png) | 285, 1005 | 56, 56 | 113×113 | 1 | add | фонарь Макс | свет |
| C215 | Свет · аметист слева | [spr_cga_light_86](art/fx/spr_cga_light_86.png) | 86, 518 | 54, 54 | 109×109 | 1 | add | всегда | свет |
| C216 | Свет · грибы шахты | [spr_cga_light_158](art/fx/spr_cga_light_158.png) | 158, 526 | 37, 37 | 75×75 | 1 | add | всегда | свет |
| C217 | Свет · аметист справа | [spr_cga_light_713](art/fx/spr_cga_light_713.png) | 713, 524 | 41, 41 | 83×83 | 1 | add | всегда | свет |
| C218 | Свет · грибы у лаза | [spr_cga_light_666](art/fx/spr_cga_light_666.png) | 666, 526 | 27, 27 | 55×55 | 1 | add | всегда | свет |
| C219 | Свет · свечи шахты | [spr_cga_light_387](art/fx/spr_cga_light_387.png) | 387, 522 | 45, 45 | 91×91 | 1 | add | всегда | свет |
| C220 | Искры над огнём | [spr_cga_flame_147](art/fx/spr_cga_flame_147.png) | 147, 940 | 115, 115 | 231×231 | 1 | add | всегда | свет |
| C221 | Искры над огнём | [spr_cga_flame_800](art/fx/spr_cga_flame_800.png) | 800, 940 | 115, 115 | 231×231 | 1 | add | всегда | свет |
| C222 | Свет в глазах | [spr_cga_eyes](art/fx/spr_cga_eyes.png) | 487, 960 | 17, 11 | 35×23 | 1 | add | страж стоит с опущенными руками | свет |
| C223 | Спираль на груди | [spr_cga_chest](art/fx/spr_cga_chest.png) | 487, 985 | 17, 17 | 35×35 | 1 | add | страж стоит с опущенными руками | свет |
| C224 | Холодные огоньки | [spr_cga_sprites](art/fx/spr_cga_sprites.png) | 103, 220 | 0, 0 | 654×764 | 1 | add | всегда | свет |

## Виньетка · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C225 | Маска шахты | [spr_cga_mask_shaft](art/fx/spr_cga_mask_shaft.png) | 0, 0 | 0, 0 | 960×540 | 1 | mul | всегда | свет |
| C226 | Маска арены | [spr_cga_mask_hall](art/fx/spr_cga_mask_hall.png) | 0, 540 | 0, 0 | 960×540 | 1 | mul | всегда | свет |

## Холод у выхода · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| C227 | Свет из ледяного зала | [spr_cga_exit_glow](art/fx/spr_cga_exit_glow.png) | 937, 77 | 70, 62 | 93×125 | 1 | add | всегда | свет |
