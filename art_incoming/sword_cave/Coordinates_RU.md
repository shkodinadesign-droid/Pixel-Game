# Зал Хранителя · координаты в пикселях

Используй X и Y в комнате 960 × 540. Отсчёт идёт от верхнего левого угла, вправо и вниз. Чтобы найти ресурс, введи ID в [поиск на карте](preview/Map.html). Нажатие на имя в таблице открывает PNG. Настройки импорта собраны в [assets.csv](assets.csv).

Опора задаётся в исходном кадре до отражения. Знак минус в графе X-масштаба означает отражение. Масштаб по Y всегда 1. Для X-масштаба 1 левый край равен X − ox, для −1 он равен X + ox − ширина. Верх равен Y − oy. Отрицательные края и позиции за пределами комнаты нужны для обрамления. В GML применяй координаты опоры.

В таблице показан один кадр перед диалогом. «Игра» в графе источника обозначает контрольный образец для сравнения. Макс рисуется своим объектом между Draw и Draw End, даже если в условной нумерации кадра S102 расположен перед S103. В кадре они не пересекаются. Случайные капли и светлячки рисует cave_fx_draw().

Режимы normal, add и mul соответствуют обычному наложению, сложению света и умножению на цвет маски. Изображения для add могут выглядеть почти чёрными вне игры. Таблица даёт порядок в пределах события.

## Дальний план · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S001 | Подземное озеро, арки и водопады | [spr_swc_grotto](art/ground/spr_swc_grotto.png) | 0, 80 | 0, 0 | 960×390 | 1 | normal | всегда | фон |
| S002 | Блики водопада | [spr_swc_water_178](art/fx/spr_swc_water_178.png) | 178, 386 | 71, 215 | 143×262 | 1 | add | всегда | свет |
| S003 | Блики водопада | [spr_swc_water_280](art/fx/spr_swc_water_280.png) | 280, 386 | 71, 227 | 143×274 | 1 | add | всегда | свет |
| S004 | Блики водопада | [spr_swc_water_379](art/fx/spr_swc_water_379.png) | 379, 386 | 71, 204 | 143×251 | 1 | add | всегда | свет |
| S005 | Огоньки у дальнего моста | [spr_swc_far_glow](art/fx/spr_swc_far_glow.png) | 189, 314 | 0, 0 | 431×62 | 1 | add | всегда | свет |

## Арки, знамёна и фонари · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S006 | Входная арка | [spr_swc_archway](art/new/spr_swc_archway.png) | 62, 470 | 100, 278 | 200×278 | 1 | normal | всегда | новый |
| S007 | Знамя Хранителя | [spr_swc_flag_01](art/new/spr_swc_flag_01.png) | 131, 344 | 29, 72 | 57×72 | 1 | normal | всегда | новый |
| S008 | Колонна святилища | [spr_swc_column_01](art/new/spr_swc_column_01.png) | 667, 470 | 40, 315 | 81×315 | 1 | normal | всегда | новый |
| S009 | Колонна святилища | [spr_swc_column_02](art/new/spr_swc_column_02.png) | 918, 470 | 40, 315 | 81×315 | -1 | normal | всегда | новый |
| S010 | Знамя Хранителя | [spr_swc_flag_02](art/new/spr_swc_flag_02.png) | 667, 280 | 31, 79 | 63×79 | 1 | normal | всегда | новый |
| S011 | Знамя Хранителя | [spr_swc_flag_02](art/new/spr_swc_flag_02.png) | 918, 280 | 31, 79 | 63×79 | -1 | normal | всегда | новый |
| S012 | Подвес со звёздами | [spr_swc_chain_01](art/new/spr_swc_chain_01.png) | 670, 71 | 88, 0 | 178×92 | 1 | normal | всегда | новый |
| S013 | Подвес со звёздами | [spr_swc_chain_02](art/new/spr_swc_chain_02.png) | 912, 71 | 88, 0 | 178×92 | -1 | normal | всегда | новый |
| S014 | Цепь фонаря | [spr_swc_wire_64](art/new/spr_swc_wire_64.png) | 64, 66 | 2, 0 | 5×218 | 1 | normal | всегда | новый |
| S015 | Подвесной фонарь | [spr_swc_lamp_01](art/new/spr_swc_lamp_01.png) | 64, 335 | 11, 57 | 23×57 | 1 | normal | всегда | новый |
| S016 | Цепь фонаря | [spr_swc_wire_512](art/new/spr_swc_wire_512.png) | 512, 66 | 2, 0 | 5×114 | 1 | normal | всегда | новый |
| S017 | Подвесной фонарь | [spr_swc_lamp_02](art/new/spr_swc_lamp_02.png) | 512, 220 | 8, 44 | 17×44 | 1 | normal | всегда | новый |
| S018 | Цепь фонаря | [spr_swc_wire_594](art/new/spr_swc_wire_594.png) | 594, 66 | 2, 0 | 5×178 | 1 | normal | всегда | новый |
| S019 | Подвесной фонарь | [spr_swc_lamp_03](art/new/spr_swc_lamp_03.png) | 594, 268 | 6, 33 | 13×33 | 1 | normal | всегда | новый |

## Границы · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S020 | Каменная кладка потолка | [spr_swc_ceiling](art/ground/spr_swc_ceiling.png) | 0, 0 | 0, 0 | 960×80 | 1 | normal | всегда | фон |
| S021 | Настил и основание | [spr_swc_floor](art/ground/spr_swc_floor.png) | 0, 470 | 0, 0 | 960×70 | 1 | normal | всегда | фон |
| S022 | Длинный сталактит | [spr_swc_cave_stal_a_01](art/variants/spr_swc_cave_stal_a_01.png) | 120, 80 | 19, 0 | 39×48 | 1 | normal | всегда | вариант из игры |
| S023 | Корень | [spr_swc_cave_root_a_01](art/variants/spr_swc_cave_root_a_01.png) | 330, 80 | 20, 0 | 40×66 | 1 | normal | всегда | вариант из игры |
| S024 | Короткий сталактит | [spr_swc_cave_stal_c_01](art/variants/spr_swc_cave_stal_c_01.png) | 560, 80 | 18, 0 | 36×32 | 1 | normal | всегда | вариант из игры |
| S025 | Мох | [spr_swc_cave_moss_01](art/variants/spr_swc_cave_moss_01.png) | 880, 80 | 24, 0 | 49×46 | -1 | normal | всегда | вариант из игры |

## Свод · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S026 | Свод с аметистами | [spr_swc_vault_01](art/new/spr_swc_vault_01.png) | 48, 49 | 97, 0 | 194×126 | 1 | normal | всегда | новый |
| S027 | Свод с аметистами | [spr_swc_vault_02](art/new/spr_swc_vault_02.png) | 212, 45 | 71, 0 | 142×92 | -1 | normal | всегда | новый |
| S028 | Свод с аметистами | [spr_swc_vault_03](art/new/spr_swc_vault_03.png) | 379, 38 | 79, 0 | 158×103 | 1 | normal | всегда | новый |
| S029 | Свод с аметистами | [spr_swc_vault_04](art/new/spr_swc_vault_04.png) | 504, 38 | 56, 0 | 112×73 | 1 | normal | всегда | новый |
| S030 | Свод с аметистами | [spr_swc_vault_05](art/new/spr_swc_vault_05.png) | 641, 53 | 89, 0 | 178×116 | -1 | normal | всегда | новый |
| S031 | Свод с аметистами | [spr_swc_vault_06](art/new/spr_swc_vault_06.png) | 837, 45 | 66, 0 | 131×85 | -1 | normal | всегда | новый |
| S032 | Свод с аметистами | [spr_swc_vault_07](art/new/spr_swc_vault_07.png) | 965, 48 | 92, 0 | 184×119 | 1 | normal | всегда | новый |
| S033 | Корни со светящимися цветами | [spr_swc_roots_01](art/new/spr_swc_roots_01.png) | 39, 53 | 90, 0 | 181×149 | -1 | normal | всегда | новый |
| S034 | Сталактиты с колокольчиками | [spr_swc_bells_01](art/new/spr_swc_bells_01.png) | 314, 56 | 37, 0 | 75×59 | -1 | normal | всегда | новый |
| S035 | Сталактиты с колокольчиками | [spr_swc_bells_02](art/new/spr_swc_bells_02.png) | 462, 53 | 38, 0 | 77×61 | 1 | normal | всегда | новый |
| S036 | Корни со светящимися цветами | [spr_swc_roots_02](art/new/spr_swc_roots_02.png) | 643, 56 | 74, 0 | 149×123 | 1 | normal | всегда | новый |
| S037 | Корни со светящимися цветами | [spr_swc_roots_03](art/new/spr_swc_roots_03.png) | 946, 49 | 66, 0 | 133×109 | -1 | normal | всегда | новый |
| S038 | Свод с аметистами | [spr_swc_vault_08](art/new/spr_swc_vault_08.png) | 0, -59 | 130, 0 | 261×170 | 1 | normal | всегда | новый |
| S039 | Свод с аметистами | [spr_swc_vault_09](art/new/spr_swc_vault_09.png) | 197, -51 | 102, 0 | 203×132 | -1 | normal | всегда | новый |
| S040 | Свод с аметистами | [spr_swc_vault_10](art/new/spr_swc_vault_10.png) | 333, -69 | 90, 0 | 180×117 | 1 | normal | всегда | новый |
| S041 | Свод с аметистами | [spr_swc_vault_11](art/new/spr_swc_vault_11.png) | 505, -55 | 77, 0 | 153×99 | -1 | normal | всегда | новый |
| S042 | Свод с аметистами | [spr_swc_vault_12](art/new/spr_swc_vault_12.png) | 681, -65 | 115, 0 | 230×150 | 1 | normal | всегда | новый |
| S043 | Свод с аметистами | [spr_swc_vault_13](art/new/spr_swc_vault_13.png) | 824, -78 | 100, 0 | 200×130 | -1 | normal | всегда | новый |
| S044 | Свод с аметистами | [spr_swc_vault_14](art/new/spr_swc_vault_14.png) | 955, -59 | 126, 0 | 252×164 | 1 | normal | всегда | новый |

## Свет в гроте · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S045 | Трещина в своде | [spr_swc_crack](art/fx/spr_swc_crack.png) | 752, 79 | 37, 79 | 76×108 | 1 | add | всегда | свет |
| S046 | Блики в камнях и корнях | [spr_swc_ceiling_fx](art/fx/spr_swc_ceiling_fx.png) | 0, 0 | 0, 0 | 960×217 | 1 | add | всегда | свет |
| S047 | Лунный луч | [spr_swc_shaft](art/fx/spr_swc_shaft.png) | 755, 80 | 57, 0 | 205×403 | 1 | add | всегда | свет |
| S048 | Отражённый свет над озером | [spr_swc_spill](art/fx/spr_swc_spill.png) | 227, 79 | 0, 0 | 198×326 | 1 | add | всегда | свет |
| S049 | Свет из трещины | [spr_swc_source](art/fx/spr_swc_source.png) | 754, 93 | 139, 93 | 279×327 | 1 | add | всегда | свет |
| S050 | Ореол меча | [spr_swc_relic](art/fx/spr_swc_relic.png) | 790, 394 | 91, 122 | 183×245 | 1 | add | !T3.sword_received | свет |
| S051 | Свет правого выхода | [spr_swc_exit](art/fx/spr_swc_exit.png) | 950, 422 | 116, 131 | 126×249 | 1 | add | всегда | свет |
| S052 | Пыльца в луче | [spr_swc_stardust](art/fx/spr_swc_stardust.png) | 719, 103 | 0, 0 | 149×316 | 1 | add | всегда | свет |
| S053 | Пылинки у выхода и над озером | [spr_swc_air](art/fx/spr_swc_air.png) | 294, 146 | 0, 0 | 666×316 | 1 | add | всегда | свет |

## Печать · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S054 | Гнёзда трёх звёзд | [spr_swc_seal_cores](art/fx/spr_swc_seal_cores.png) | 790, 331 | 59, 73 | 115×50 | 1 | normal | !T3.sword_received | магия |
| S055 | Печать трёх испытаний | [spr_swc_seal](art/fx/spr_swc_seal.png) | 790, 331 | 147, 147 | 295×295 | 1 | add | !T3.sword_received | магия |

## Задний декор · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S056 | Большие сталагмиты | [spr_swc_cave_stalag_big_01](art/variants/spr_swc_cave_stalag_big_01.png) | 143, 470 | 35, 79 | 70×79 | 1 | normal | всегда | вариант из игры |
| S057 | Скалы и папоротник | [spr_swc_fern_01](art/new/spr_swc_fern_01.png) | 52, 470 | 58, 99 | 118×99 | 1 | normal | всегда | новый |
| S058 | Крупный валун | [spr_swc_cave_rock_big_01](art/variants/spr_swc_cave_rock_big_01.png) | 213, 470 | 28, 43 | 56×43 | -1 | normal | всегда | вариант из игры |
| S059 | Скалы и папоротник | [spr_swc_fern_02](art/new/spr_swc_fern_02.png) | 275, 470 | 32, 54 | 65×54 | -1 | normal | всегда | новый |
| S060 | Камень | [spr_swc_cave_rock_small_01](art/variants/spr_swc_cave_rock_small_01.png) | 351, 470 | 16, 23 | 32×23 | 1 | normal | всегда | вариант из игры |
| S061 | Камень | [spr_swc_cave_rock_small_02](art/variants/spr_swc_cave_rock_small_02.png) | 574, 470 | 16, 23 | 33×23 | -1 | normal | всегда | вариант из игры |
| S062 | Скалы и папоротник | [spr_swc_fern_03](art/new/spr_swc_fern_03.png) | 597, 470 | 50, 85 | 101×85 | 1 | normal | всегда | новый |
| S063 | Крупный валун | [spr_swc_cave_rock_big_02](art/variants/spr_swc_cave_rock_big_02.png) | 703, 470 | 22, 34 | 45×34 | 1 | normal | всегда | вариант из игры |
| S064 | Малые сталагмиты | [spr_swc_cave_stalag_small_01](art/variants/spr_swc_cave_stalag_small_01.png) | 862, 470 | 18, 40 | 37×40 | 1 | normal | всегда | вариант из игры |
| S065 | Скалы и папоротник | [spr_swc_fern_04](art/new/spr_swc_fern_04.png) | 948, 470 | 45, 76 | 90×76 | -1 | normal | всегда | новый |

## Камни и растения · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S066 | Разбитая колонна | [spr_swc_cave_pillar_01](art/variants/spr_swc_cave_pillar_01.png) | 240, 470 | 30, 66 | 61×66 | 1 | normal | всегда | вариант из игры |
| S067 | Рунный камень | [spr_swc_cave_rune_01](art/variants/spr_swc_cave_rune_01.png) | 860, 470 | 57, 68 | 115×68 | 1 | normal | всегда | вариант из игры |
| S068 | Крупный кристалл | [spr_swc_cave_crystal_big_01](art/variants/spr_swc_cave_crystal_big_01.png) | 730, 470 | 28, 44 | 56×44 | 1 | normal | всегда | вариант из игры |
| S069 | Малый кристалл | [spr_swc_cave_crystal_small_01](art/variants/spr_swc_cave_crystal_small_01.png) | 852, 470 | 11, 19 | 23×19 | 1 | normal | всегда | вариант из игры |
| S070 | Грибы справа от Макс | [spr_swc_cave_mush_b_01](art/variants/spr_swc_cave_mush_b_01.png) | 420, 470 | 16, 28 | 33×28 | 1 | normal | всегда | вариант из игры |
| S071 | Аметист | [spr_swc_jewel_01](art/new/spr_swc_jewel_01.png) | 109, 470 | 25, 51 | 51×51 | -1 | normal | всегда | новый |
| S072 | Малый кристалл | [spr_swc_cave_crystal_small_02](art/variants/spr_swc_cave_crystal_small_02.png) | 78, 470 | 11, 19 | 23×19 | 1 | normal | всегда | вариант из игры |
| S073 | Голубые грибы | [spr_swc_shroom_01](art/new/spr_swc_shroom_01.png) | 166, 470 | 18, 31 | 37×31 | -1 | normal | всегда | новый |
| S074 | Малые грибы | [spr_swc_cave_mush_c_01](art/variants/spr_swc_cave_mush_c_01.png) | 315, 470 | 12, 16 | 25×16 | 1 | normal | всегда | вариант из игры |
| S075 | Голубые грибы | [spr_swc_shroom_02](art/new/spr_swc_shroom_02.png) | 555, 470 | 14, 24 | 29×24 | 1 | normal | всегда | новый |
| S076 | Свечи | [spr_swc_candles_01](art/new/spr_swc_candles_01.png) | 233, 406 | 15, 27 | 30×27 | 1 | normal | всегда | новый |
| S077 | Свечи | [spr_swc_candles_02](art/new/spr_swc_candles_02.png) | 259, 470 | 12, 21 | 23×21 | 1 | normal | всегда | новый |
| S078 | Свечи | [spr_swc_candles_03](art/new/spr_swc_candles_03.png) | 828, 470 | 11, 21 | 23×21 | 1 | normal | всегда | новый |
| S079 | Отсвет на земле | [spr_swc_pool_730](art/fx/spr_swc_pool_730.png) | 730, 468 | 67, 35 | 135×71 | 1 | add | всегда | свет |
| S080 | Отсвет на земле | [spr_swc_pool_790](art/fx/spr_swc_pool_790.png) | 790, 468 | 66, 35 | 133×71 | 1 | add | !T3.sword_received | свет |
| S081 | Отсвет на земле | [spr_swc_pool_850](art/fx/spr_swc_pool_850.png) | 850, 468 | 60, 35 | 121×71 | 1 | add | всегда | свет |
| S082 | Отсвет на земле | [spr_swc_pool_926](art/fx/spr_swc_pool_926.png) | 926, 468 | 87, 35 | 121×71 | 1 | add | всегда | свет |
| S083 | Отсвет на земле | [spr_swc_pool_654](art/fx/spr_swc_pool_654.png) | 654, 468 | 60, 34 | 121×69 | 1 | add | keeper_alpha | свет |
| S084 | Отсвет на земле | [spr_swc_pool_391](art/fx/spr_swc_pool_391.png) | 391, 468 | 89, 35 | 179×71 | 1 | add | фонарь Макс | свет |
| S085 | Отсвет на земле | [spr_swc_pool_239](art/fx/spr_swc_pool_239.png) | 239, 468 | 67, 35 | 135×71 | 1 | add | всегда | свет |
| S086 | Отсвет на земле | [spr_swc_pool_165](art/fx/spr_swc_pool_165.png) | 165, 468 | 37, 35 | 75×71 | 1 | add | всегда | свет |
| S087 | Отсвет на земле | [spr_swc_pool_114](art/fx/spr_swc_pool_114.png) | 114, 468 | 64, 35 | 129×71 | 1 | add | всегда | свет |
| S088 | Отсвет на земле | [spr_swc_pool_552](art/fx/spr_swc_pool_552.png) | 552, 468 | 41, 34 | 83×69 | 1 | add | всегда | свет |
| S089 | Контактная тень Макс | [spr_swc_shadow_max](art/fx/spr_swc_shadow_max.png) | 394, 469 | 19, 3 | 39×7 | 1 | normal | позиция Макс | тень |
| S090 | Контактная тень Хранителя | [spr_swc_shadow_keeper](art/fx/spr_swc_shadow_keeper.png) | 653, 469 | 37, 3 | 75×7 | 1 | normal | keeper_alpha | тень |
| S091 | Контактная тень | [spr_swc_shadow_792](art/fx/spr_swc_shadow_792.png) | 792, 469 | 45, 3 | 91×7 | 1 | normal | всегда | тень |
| S092 | Контактная тень | [spr_swc_shadow_105](art/fx/spr_swc_shadow_105.png) | 105, 469 | 26, 3 | 53×7 | 1 | normal | всегда | тень |
| S093 | Контактная тень | [spr_swc_shadow_239](art/fx/spr_swc_shadow_239.png) | 239, 469 | 30, 3 | 61×7 | 1 | normal | всегда | тень |
| S094 | Контактная тень | [spr_swc_shadow_425](art/fx/spr_swc_shadow_425.png) | 425, 469 | 13, 3 | 27×7 | 1 | normal | всегда | тень |
| S095 | Контактная тень | [spr_swc_shadow_730](art/fx/spr_swc_shadow_730.png) | 730, 469 | 24, 3 | 49×7 | 1 | normal | всегда | тень |
| S096 | Контактная тень | [spr_swc_shadow_860](art/fx/spr_swc_shadow_860.png) | 860, 469 | 51, 3 | 103×7 | 1 | normal | всегда | тень |

## Свет у пола · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S097 | Искры на воде | [spr_swc_lake_stars](art/fx/spr_swc_lake_stars.png) | 124, 305 | 0, 0 | 485×152 | 1 | add | всегда | свет |
| S098 | Тёплый свет за Макс | [spr_swc_max_warm](art/fx/spr_swc_max_warm.png) | 388, 455 | 96, 57 | 199×115 | 1 | add | фонарь Макс | свет |
| S099 | Свет Хранителя | [spr_swc_keeper_aura](art/fx/spr_swc_keeper_aura.png) | 653, 439 | 65, 56 | 131×113 | 1 | add | keeper_alpha | свет |

## Алтарь · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S100 | Меч героя | [spr_swc_sword](art/new/spr_swc_sword.png) | 790, 436 | 15, 69 | 30×69 | 1 | normal | !T3.sword_received | новый |
| S101 | Постамент со спиралью | [spr_swc_plinth](art/new/spr_swc_plinth.png) | 790, 470 | 30, 40 | 61×40 | 1 | normal | всегда | новый |

## Хранитель · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S102 | Хранитель | [spr_cave_keeper](references/spr_cave_keeper.png) | 660, 470 | 33, 86 | 104×89 | -1 | normal | keeper_alpha | игра |

## Макс · obj_max_side

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S103 | Фонарь на поясе | [belt_preview](references/belt_preview.png) | 388, 455 | 2, 3 | 5×7 | 1 | normal | фонарь Макс | игра |
| S104 | Макс перед диалогом | [spr_max_idle_right](references/spr_max_idle_right.png) | 378, 423 | 0, 0 | 32×48 | 1 | normal | позиция Макс | игра |

## Передний план · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S105 | Скалы и папоротник | [spr_swc_fern_05](art/new/spr_swc_fern_05.png) | -3, 549 | 76, 129 | 154×129 | 1 | normal | всегда | новый |
| S106 | Скалы и папоротник | [spr_swc_fern_06](art/new/spr_swc_fern_06.png) | 107, 557 | 50, 85 | 101×85 | -1 | normal | всегда | новый |
| S107 | Скалы и папоротник | [spr_swc_fern_07](art/new/spr_swc_fern_07.png) | 208, 568 | 42, 72 | 86×72 | 1 | normal | всегда | новый |
| S108 | Скалы и папоротник | [spr_swc_fern_08](art/new/spr_swc_fern_08.png) | 885, 570 | 55, 93 | 111×94 | 1 | normal | всегда | новый |
| S109 | Скалы и папоротник | [spr_swc_fern_09](art/new/spr_swc_fern_09.png) | 976, 560 | 75, 127 | 150×127 | -1 | normal | всегда | новый |
| S110 | Аметист | [spr_swc_jewel_02](art/new/spr_swc_jewel_02.png) | 45, 539 | 17, 34 | 34×34 | 1 | normal | всегда | новый |
| S111 | Отблеск аметиста | [spr_swc_front_45](art/fx/spr_swc_front_45.png) | 0, 474 | 0, 0 | 92×66 | 1 | add | всегда | свет |
| S112 | Аметист | [spr_swc_jewel_03](art/new/spr_swc_jewel_03.png) | 145, 561 | 15, 30 | 30×30 | -1 | normal | всегда | новый |
| S113 | Отблеск аметиста | [spr_swc_front_145](art/fx/spr_swc_front_145.png) | 100, 496 | 0, 0 | 91×44 | 1 | add | всегда | свет |
| S114 | Аметист | [spr_swc_jewel_04](art/new/spr_swc_jewel_04.png) | 911, 555 | 21, 42 | 42×42 | 1 | normal | всегда | новый |
| S115 | Отблеск аметиста | [spr_swc_front_911](art/fx/spr_swc_front_911.png) | 865, 490 | 0, 0 | 93×50 | 1 | add | всегда | свет |
| S116 | Кромка настила | [spr_swc_rim](art/fx/spr_swc_rim.png) | 38, 469 | 0, 0 | 809×1 | 1 | add | всегда | свет |

## Огоньки · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S117 | Свет подвесного фонаря | [spr_swc_lantern_64](art/fx/spr_swc_lantern_64.png) | 64, 315 | 64, 106 | 171×213 | 1 | add | всегда | свет |
| S118 | Свет подвесного фонаря | [spr_swc_lantern_512](art/fx/spr_swc_lantern_512.png) | 512, 205 | 82, 82 | 165×165 | 1 | add | всегда | свет |
| S119 | Свет подвесного фонаря | [spr_swc_lantern_594](art/fx/spr_swc_lantern_594.png) | 594, 257 | 61, 61 | 123×123 | 1 | add | всегда | свет |
| S120 | Сияние · свечи | [spr_swc_shine_232_388](art/fx/spr_swc_shine_232_388.png) | 232, 388 | 53, 53 | 107×107 | 1 | add | всегда | свет |
| S121 | Сияние · свечи | [spr_swc_shine_254_455](art/fx/spr_swc_shine_254_455.png) | 254, 455 | 36, 36 | 73×73 | 1 | add | всегда | свет |
| S122 | Сияние · свечи | [spr_swc_shine_829_456](art/fx/spr_swc_shine_829_456.png) | 829, 456 | 46, 46 | 93×93 | 1 | add | всегда | свет |
| S123 | Сияние · грибы | [spr_swc_shine_167_452](art/fx/spr_swc_shine_167_452.png) | 167, 452 | 36, 36 | 73×73 | 1 | add | всегда | свет |
| S124 | Сияние · грибы | [spr_swc_shine_551_454](art/fx/spr_swc_shine_551_454.png) | 551, 454 | 34, 34 | 69×69 | 1 | add | всегда | свет |
| S125 | Сияние · аметист | [spr_swc_shine_730_443](art/fx/spr_swc_shine_730_443.png) | 730, 443 | 70, 70 | 141×141 | 1 | add | всегда | свет |
| S126 | Сияние · самоцвет | [spr_swc_shine_851_458](art/fx/spr_swc_shine_851_458.png) | 851, 458 | 31, 31 | 63×63 | 1 | add | всегда | свет |
| S127 | Сияние · посох | [spr_swc_shine_638_416](art/fx/spr_swc_shine_638_416.png) | 638, 416 | 28, 28 | 57×57 | 1 | add | keeper_alpha | свет |
| S128 | Сияние · аметист | [spr_swc_shine_110_441](art/fx/spr_swc_shine_110_441.png) | 110, 441 | 67, 67 | 135×135 | 1 | add | всегда | свет |
| S129 | Сияние · постамент | [spr_swc_shine_790_445](art/fx/spr_swc_shine_790_445.png) | 790, 445 | 23, 23 | 47×47 | 1 | add | всегда | свет |
| S130 | Сияние · меч | [spr_swc_shine_790_389](art/fx/spr_swc_shine_790_389.png) | 790, 389 | 50, 50 | 101×101 | 1 | add | !T3.sword_received | свет |
| S131 | Сияние · меч | [spr_swc_shine_790_413](art/fx/spr_swc_shine_790_413.png) | 790, 413 | 34, 34 | 69×69 | 1 | add | !T3.sword_received | свет |
| S132 | Сияние · фонарь Макс | [spr_swc_shine_388_455](art/fx/spr_swc_shine_388_455.png) | 388, 455 | 50, 50 | 101×101 | 1 | add | фонарь Макс | свет |
| S133 | Капли и пыль | [motepreview](references/motepreview.png) | 279, 380 | 0, 0 | 1×4 | 1 | normal | случайные частицы | игра |
| S134 | Светлячки | [firepreview](references/firepreview.png) | 18, 70 | 0, 0 | 907×390 | 1 | add | случайные частицы | игра |
| S135 | Золотая россыпь у печати | [spr_swc_gold_dust](art/fx/spr_swc_gold_dust.png) | 790, 409 | 341, 148 | 452×190 | 1 | add | !T3.sword_received | свет |
| S136 | Искра на посохе | [spr_swc_staff](art/fx/spr_swc_staff.png) | 638, 415 | 18, 18 | 47×37 | 1 | add | keeper_alpha | свет |

## Цвет зала · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| S137 | Затемнение по краям | [spr_swc_grade](art/fx/spr_swc_grade.png) | 0, 0 | 0, 0 | 960×540 | 1 | mul | всегда | свет |
| S138 | Холодный оттенок | [spr_swc_lift](art/fx/spr_swc_lift.png) | 0, 0 | 0, 0 | 960×540 | 1 | add | всегда | свет |
