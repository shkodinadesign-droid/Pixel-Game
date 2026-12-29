# Испытание доброты · координаты сборки

Карта для комнаты `rm_trial3_tish` размером 2592 × 540. Начало в левом верхнем углу. X вправо, Y вниз. Шаг позиции 1 пиксель игры. Введи код строки в [интерактивной карте](preview/Map.html). Каждое имя PNG в таблице открывает исходное изображение этой позиции.

Контрольный кадр показывает момент, когда Тиш уже держится за корень, а Макс вернула фонарь и ещё не взяла моток. Только в этом кадре `box_x = 1420`, центр Макс выбран на X = 1454. Точки перемещения и условия находятся в [placements.csv](placements.csv). [Доски, смена поз, финальные маски](alternates.csv) и [состояния сцены](game_states.csv) дополняют основной кадр.

В GameMaker X, Y задают мировую позицию опоры. Для sx = 1 угол изображения равен (X − ox, Y − oy). Для sx = −1 он равен (X + ox − ширина, Y − oy). В каждом случае sy = 1. Масштаб и оттенок уже включены в PNG. `rawScale` и `rawTint` нужны только для редактирования. Опора по нижней кромке может совпасть с высотой изображения. Не обрезать прозрачные поля. Варианты в `references/game` иллюстрируют существующую отрисовку. Их не импортировать.

В таблице `normal` означает обычную прозрачность, `add` — сложение света. Данные `source` различают оформление, игровой ресурс и код. Отрицательные координаты и выход за нижний край предусмотрены. Файл [Claude_Kindness_Trial_RU.md](Claude_Kindness_Trial_RU.md) задаёт обработку живых объектов.

## Дальний план · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K001 | Левый зал с акведуком | [spr_kt_west](art/ground/spr_kt_west.png) | 0, 0 | 0, 0 | 1096×540 | 1 | normal | всегда | фон |
| K002 | Озеро под деревом | [spr_kt_lake](art/ground/spr_kt_lake.png) | 1096, 0 | 0, 0 | 1128×540 | 1 | normal | всегда | фон |
| K003 | Правая галерея | [spr_kt_east](art/ground/spr_kt_east.png) | 2224, 0 | 0, 0 | 368×540 | 1 | normal | всегда | фон |
| K004 | Древо доброты | [spr_kt_willow](art/ground/spr_kt_willow.png) | 1660, 395 | 295, 307 | 579×314 | 1 | normal | всегда | дальний план |
| K005 | Боковая кладка · 1 | [spr_kt_wall_1](art/ground/spr_kt_wall_1.png) | 0, 0 | 0, 0 | 864×540 | 1 | normal | всегда | кладка |
| K006 | Боковая кладка · 2 | [spr_kt_wall_2](art/ground/spr_kt_wall_2.png) | 864, 0 | 0, 0 | 864×540 | 1 | normal | всегда | кладка |
| K007 | Боковая кладка · 3 | [spr_kt_wall_3](art/ground/spr_kt_wall_3.png) | 1728, 0 | 0, 0 | 864×540 | 1 | normal | всегда | кладка |

## Свет на воде · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K008 | Водная дымка и отражения | [spr_kt_reflection_372](art/fx/spr_kt_reflection_372.png) | 372, 390 | 322, 95 | 626×191 | 1 | add | всегда | свет |
| K009 | Водная дымка и отражения | [spr_kt_reflection_771](art/fx/spr_kt_reflection_771.png) | 771, 395 | 235, 95 | 490×191 | 1 | add | всегда | свет |
| K010 | Водная дымка и отражения | [spr_kt_reflection_1681](art/fx/spr_kt_reflection_1681.png) | 1681, 389 | 514, 95 | 1073×191 | 1 | add | всегда | свет |
| K011 | Водная дымка и отражения | [spr_kt_reflection_2397](art/fx/spr_kt_reflection_2397.png) | 2397, 394 | 216, 95 | 405×191 | 1 | add | всегда | свет |
| K012 | Брызги водопада | [spr_kt_falls_205](art/fx/spr_kt_falls_205.png) | 205, 393 | 51, 24 | 103×49 | 1 | add | всегда | свет |
| K013 | Брызги водопада | [spr_kt_falls_317](art/fx/spr_kt_falls_317.png) | 317, 393 | 51, 24 | 103×53 | 1 | add | всегда | свет |
| K014 | Брызги водопада | [spr_kt_falls_437](art/fx/spr_kt_falls_437.png) | 437, 393 | 51, 24 | 103×53 | 1 | add | всегда | свет |
| K015 | Брызги водопада | [spr_kt_falls_1180](art/fx/spr_kt_falls_1180.png) | 1180, 382 | 51, 24 | 103×49 | 1 | add | всегда | свет |
| K016 | Брызги водопада | [spr_kt_falls_1248](art/fx/spr_kt_falls_1248.png) | 1248, 382 | 51, 24 | 103×49 | 1 | add | всегда | свет |
| K017 | Брызги водопада | [spr_kt_falls_1322](art/fx/spr_kt_falls_1322.png) | 1322, 382 | 51, 24 | 103×50 | 1 | add | всегда | свет |
| K018 | Брызги водопада | [spr_kt_falls_1946](art/fx/spr_kt_falls_1946.png) | 1946, 382 | 51, 24 | 103×50 | 1 | add | всегда | свет |
| K019 | Брызги водопада | [spr_kt_falls_2024](art/fx/spr_kt_falls_2024.png) | 2024, 382 | 51, 24 | 103×49 | 1 | add | всегда | свет |
| K020 | Искры на воде · 1 | [spr_kt_stars_1](art/fx/spr_kt_stars_1.png) | 186, 381 | 0, 0 | 675×50 | 1 | add | всегда | свет |
| K021 | Искры на воде · 2 | [spr_kt_stars_2](art/fx/spr_kt_stars_2.png) | 1312, 390 | 0, 0 | 590×42 | 1 | add | всегда | свет |
| K022 | Искры на воде · 3 | [spr_kt_stars_3](art/fx/spr_kt_stars_3.png) | 2009, 381 | 0, 0 | 351×47 | 1 | add | всегда | свет |

## Аркады и подвески · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K023 | Стрельчатая арка | [spr_kt_archway](art/new/spr_kt_archway.png) | 30, 470 | 107, 296 | 213×296 | 1 | normal | всегда | декор |
| K024 | Стрельчатая арка | [spr_kt_archway_02](art/new/spr_kt_archway_02.png) | 1079, 470 | 119, 331 | 238×331 | 1 | normal | всегда | декор |
| K025 | Стрельчатая арка | [spr_kt_archway_03](art/new/spr_kt_archway_03.png) | 2540, 470 | 107, 296 | 213×296 | 1 | normal | всегда | декор |
| K026 | Каменная колонна | [spr_kt_column_464](art/new/spr_kt_column_464.png) | 464, 470 | 40, 298 | 81×298 | 1 | normal | всегда | декор |
| K027 | Знамя доброты | [spr_kt_pennant](art/new/spr_kt_pennant.png) | 464, 297 | 29, 73 | 59×73 | 1 | normal | всегда | декор |
| K028 | Каменная колонна | [spr_kt_column_954](art/new/spr_kt_column_954.png) | 954, 470 | 40, 290 | 81×290 | 1 | normal | всегда | декор |
| K029 | Знамя Хранителя | [spr_kt_flag](art/new/spr_kt_flag.png) | 954, 305 | 31, 77 | 61×77 | 1 | normal | всегда | декор |
| K030 | Каменная колонна | [spr_kt_column_1199](art/new/spr_kt_column_1199.png) | 1199, 470 | 41, 295 | 81×295 | 1 | normal | всегда | декор |
| K031 | Знамя доброты | [spr_kt_pennant](art/new/spr_kt_pennant.png) | 1199, 300 | 29, 73 | 59×73 | -1 | normal | всегда | декор |
| K032 | Каменная колонна | [spr_kt_column_2101](art/new/spr_kt_column_2101.png) | 2101, 470 | 40, 324 | 81×324 | 1 | normal | всегда | декор |
| K033 | Знамя доброты | [spr_kt_pennant](art/new/spr_kt_pennant.png) | 2101, 271 | 29, 73 | 59×73 | 1 | normal | всегда | декор |
| K034 | Каменная колонна | [spr_kt_column_2254](art/new/spr_kt_column_2254.png) | 2254, 470 | 41, 288 | 81×288 | 1 | normal | всегда | декор |
| K035 | Знамя Хранителя | [spr_kt_flag](art/new/spr_kt_flag.png) | 2254, 307 | 31, 77 | 61×77 | -1 | normal | всегда | декор |
| K036 | Звёздная цепь | [spr_kt_chain](art/new/spr_kt_chain.png) | 123, 102 | 94, 0 | 189×98 | 1 | normal | всегда | декор |
| K037 | Звёздная цепь | [spr_kt_chain_02](art/new/spr_kt_chain_02.png) | 441, 102 | 91, 0 | 183×95 | -1 | normal | всегда | декор |
| K038 | Звёздная цепь | [spr_kt_chain_03](art/new/spr_kt_chain_03.png) | 930, 123 | 113, 0 | 227×118 | 1 | normal | всегда | декор |
| K039 | Звёздная цепь | [spr_kt_chain_04](art/new/spr_kt_chain_04.png) | 1216, 118 | 108, 0 | 217×113 | -1 | normal | всегда | декор |
| K040 | Звёздная цепь | [spr_kt_chain_05](art/new/spr_kt_chain_05.png) | 2076, 75 | 94, 0 | 189×98 | 1 | normal | всегда | декор |
| K041 | Звёздная цепь | [spr_kt_chain_06](art/new/spr_kt_chain_06.png) | 2292, 79 | 107, 0 | 215×112 | -1 | normal | всегда | декор |
| K042 | Звёздная цепь | [spr_kt_chain_07](art/new/spr_kt_chain_07.png) | 2390, 53 | 86, 0 | 172×89 | 1 | normal | всегда | декор |

## Подвесные фонари · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K043 | Цепь фонаря | [spr_kt_wire_63](art/new/spr_kt_wire_63.png) | 63, 110 | 2, 0 | 5×146 | 1 | normal | всегда | декор |
| K044 | Подвесной фонарь | [spr_kt_lamp](art/new/spr_kt_lamp.png) | 63, 314 | 12, 62 | 25×62 | 1 | normal | всегда | декор |
| K045 | Цепь фонаря | [spr_kt_wire_285](art/new/spr_kt_wire_285.png) | 285, 110 | 2, 0 | 5×82 | 1 | normal | всегда | декор |
| K046 | Подвесной фонарь | [spr_kt_lamp_02](art/new/spr_kt_lamp_02.png) | 285, 230 | 8, 40 | 16×40 | 1 | normal | всегда | декор |
| K047 | Цепь фонаря | [spr_kt_wire_526](art/new/spr_kt_wire_526.png) | 526, 110 | 2, 0 | 5×154 | 1 | normal | всегда | декор |
| K048 | Подвесной фонарь | [spr_kt_lamp_03](art/new/spr_kt_lamp_03.png) | 526, 306 | 9, 46 | 18×46 | 1 | normal | всегда | декор |
| K049 | Цепь фонаря | [spr_kt_wire_877](art/new/spr_kt_wire_877.png) | 877, 110 | 2, 0 | 5×106 | 1 | normal | всегда | декор |
| K050 | Подвесной фонарь | [spr_kt_lamp_04](art/new/spr_kt_lamp_04.png) | 877, 249 | 8, 42 | 17×42 | 1 | normal | всегда | декор |
| K051 | Цепь фонаря | [spr_kt_wire_1076](art/new/spr_kt_wire_1076.png) | 1076, 110 | 2, 0 | 5×162 | 1 | normal | всегда | декор |
| K052 | Подвесной фонарь | [spr_kt_lamp_05](art/new/spr_kt_lamp_05.png) | 1076, 320 | 10, 53 | 21×53 | 1 | normal | всегда | декор |
| K053 | Цепь фонаря | [spr_kt_wire_1269](art/new/spr_kt_wire_1269.png) | 1269, 110 | 2, 0 | 5×138 | 1 | normal | всегда | декор |
| K054 | Подвесной фонарь | [spr_kt_lamp_06](art/new/spr_kt_lamp_06.png) | 1269, 296 | 10, 55 | 22×55 | 1 | normal | всегда | декор |
| K055 | Цепь фонаря | [spr_kt_wire_1321](art/new/spr_kt_wire_1321.png) | 1321, 60 | 2, 0 | 5×138 | 1 | normal | всегда | декор |
| K056 | Подвесной фонарь | [spr_kt_lamp_07](art/new/spr_kt_lamp_07.png) | 1321, 234 | 7, 39 | 16×39 | 1 | normal | всегда | декор |
| K057 | Цепь фонаря | [spr_kt_wire_1972](art/new/spr_kt_wire_1972.png) | 1972, 60 | 2, 0 | 5×154 | 1 | normal | всегда | декор |
| K058 | Подвесной фонарь | [spr_kt_lamp_08](art/new/spr_kt_lamp_08.png) | 1972, 254 | 9, 49 | 19×49 | 1 | normal | всегда | декор |
| K059 | Цепь фонаря | [spr_kt_wire_2042](art/new/spr_kt_wire_2042.png) | 2042, 60 | 2, 0 | 5×210 | 1 | normal | всегда | декор |
| K060 | Подвесной фонарь | [spr_kt_lamp_09](art/new/spr_kt_lamp_09.png) | 2042, 322 | 11, 58 | 23×58 | 1 | normal | всегда | декор |
| K061 | Цепь фонаря | [spr_kt_wire_2211](art/new/spr_kt_wire_2211.png) | 2211, 60 | 2, 0 | 5×186 | 1 | normal | всегда | декор |
| K062 | Подвесной фонарь | [spr_kt_lamp_10](art/new/spr_kt_lamp_10.png) | 2211, 278 | 7, 39 | 15×39 | 1 | normal | всегда | декор |
| K063 | Цепь фонаря | [spr_kt_wire_2420](art/new/spr_kt_wire_2420.png) | 2420, 60 | 2, 0 | 5×138 | 1 | normal | всегда | декор |
| K064 | Подвесной фонарь | [spr_kt_lamp_11](art/new/spr_kt_lamp_11.png) | 2420, 241 | 9, 48 | 19×48 | 1 | normal | всегда | декор |

## Свод и берега · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K065 | Свод коридора | [spr_kt_roof_l](art/ground/spr_kt_roof_l.png) | 0, 0 | 0, 0 | 1300×120 | 1 | normal | всегда | кладка |
| K066 | Свод зала | [spr_kt_roof_r](art/ground/spr_kt_roof_r.png) | 1300, 0 | 0, 0 | 1292×70 | 1 | normal | всегда | кладка |
| K067 | Левый берег | [spr_kt_floor_l](art/ground/spr_kt_floor_l.png) | 0, 470 | 0, 0 | 1560×70 | 1 | normal | всегда | кладка |
| K068 | Правый берег | [spr_kt_floor_r](art/ground/spr_kt_floor_r.png) | 1760, 470 | 0, 0 | 832×70 | 1 | normal | всегда | кладка |

## Сталактиты и корни · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K069 | Сталактиты свода | [spr_kt_vault](art/new/spr_kt_vault.png) | -13, 86 | 89, 0 | 178×116 | 1 | normal | всегда | декор |
| K070 | Сталактиты свода | [spr_kt_vault_02](art/new/spr_kt_vault_02.png) | 141, 86 | 68, 0 | 135×88 | -1 | normal | всегда | декор |
| K071 | Сталактиты свода | [spr_kt_vault_03](art/new/spr_kt_vault_03.png) | 258, 69 | 106, 0 | 212×138 | 1 | normal | всегда | декор |
| K072 | Сталактиты свода | [spr_kt_vault_04](art/new/spr_kt_vault_04.png) | 442, 88 | 61, 0 | 122×80 | -1 | normal | всегда | декор |
| K073 | Сталактиты свода | [spr_kt_vault_05](art/new/spr_kt_vault_05.png) | 548, 69 | 76, 0 | 151×98 | 1 | normal | всегда | декор |
| K074 | Сталактиты свода | [spr_kt_vault_06](art/new/spr_kt_vault_06.png) | 679, 68 | 83, 0 | 166×108 | -1 | normal | всегда | декор |
| K075 | Сталактиты свода | [spr_kt_vault_07](art/new/spr_kt_vault_07.png) | 823, 67 | 89, 0 | 178×116 | 1 | normal | всегда | декор |
| K076 | Сталактиты свода | [spr_kt_vault_08](art/new/spr_kt_vault_08.png) | 977, 89 | 68, 0 | 135×88 | -1 | normal | всегда | декор |
| K077 | Сталактиты свода | [spr_kt_vault_09](art/new/spr_kt_vault_09.png) | 1094, 90 | 106, 0 | 212×138 | 1 | normal | всегда | декор |
| K078 | Сталактиты свода | [spr_kt_vault_10](art/new/spr_kt_vault_10.png) | 1278, 72 | 61, 0 | 122×80 | -1 | normal | всегда | декор |
| K079 | Сталактиты свода | [spr_kt_vault_11](art/new/spr_kt_vault_11.png) | 1384, 30 | 76, 0 | 151×98 | 1 | normal | всегда | декор |
| K080 | Сталактиты свода | [spr_kt_vault_12](art/new/spr_kt_vault_12.png) | 1515, 19 | 83, 0 | 166×108 | -1 | normal | всегда | декор |
| K081 | Сталактиты свода | [spr_kt_vault_13](art/new/spr_kt_vault_13.png) | 1879, 38 | 106, 0 | 212×138 | 1 | normal | всегда | декор |
| K082 | Сталактиты свода | [spr_kt_vault_14](art/new/spr_kt_vault_14.png) | 2063, 39 | 61, 0 | 122×80 | -1 | normal | всегда | декор |
| K083 | Сталактиты свода | [spr_kt_vault_15](art/new/spr_kt_vault_15.png) | 2169, 17 | 76, 0 | 151×98 | 1 | normal | всегда | декор |
| K084 | Сталактиты свода | [spr_kt_vault_16](art/new/spr_kt_vault_16.png) | 2300, 14 | 83, 0 | 166×108 | -1 | normal | всегда | декор |
| K085 | Сталактиты свода | [spr_kt_vault_17](art/new/spr_kt_vault_17.png) | 2444, 12 | 89, 0 | 178×116 | 1 | normal | всегда | декор |
| K086 | Сталактиты свода | [spr_kt_vault_18](art/new/spr_kt_vault_18.png) | 2598, 15 | 68, 0 | 135×88 | -1 | normal | всегда | декор |
| K087 | Свисающий мох | [spr_kt_moss](art/variants/spr_kt_moss.png) | 160, 120 | 24, 0 | 49×46 | 1 | normal | всегда | вариант из игры |
| K088 | Свисающие корни | [spr_kt_root_a](art/variants/spr_kt_root_a.png) | 420, 120 | 20, 0 | 40×66 | 1 | normal | всегда | вариант из игры |
| K089 | Сталактит Б | [spr_kt_stal_b](art/variants/spr_kt_stal_b.png) | 700, 120 | 22, 0 | 44×49 | 1 | normal | всегда | вариант из игры |
| K090 | Свисающий мох | [spr_kt_moss](art/variants/spr_kt_moss.png) | 980, 120 | 24, 0 | 49×46 | -1 | normal | всегда | вариант из игры |
| K091 | Сталактит В | [spr_kt_stal_c](art/variants/spr_kt_stal_c.png) | 1240, 120 | 18, 0 | 36×32 | 1 | normal | всегда | вариант из игры |
| K092 | Корень над печатью | [spr_kt_root_b](art/variants/spr_kt_root_b.png) | 1660, 70 | 23, 0 | 47×71 | 1 | normal | всегда | вариант из игры |
| K093 | Свисающий мох | [spr_kt_moss](art/variants/spr_kt_moss.png) | 1960, 70 | 24, 0 | 49×46 | 1 | normal | всегда | вариант из игры |
| K094 | Сталактит А | [spr_kt_stal_a](art/variants/spr_kt_stal_a.png) | 2260, 70 | 19, 0 | 39×48 | 1 | normal | всегда | вариант из игры |
| K095 | Лианы с бутонами | [spr_kt_roots](art/new/spr_kt_roots.png) | 18, 75 | 78, 0 | 157×129 | -1 | normal | всегда | декор |
| K096 | Гирлянда колокольчиков | [spr_kt_bells](art/new/spr_kt_bells.png) | 199, 96 | 43, 0 | 86×68 | 1 | normal | всегда | декор |
| K097 | Цветущая глициния | [spr_kt_wisteria](art/new/spr_kt_wisteria.png) | 372, 69 | 57, 0 | 115×94 | 1 | normal | всегда | декор |
| K098 | Лианы с бутонами | [spr_kt_roots_02](art/new/spr_kt_roots_02.png) | 679, 76 | 58, 0 | 117×96 | 1 | normal | всегда | декор |
| K099 | Гирлянда колокольчиков | [spr_kt_bells_02](art/new/spr_kt_bells_02.png) | 776, 88 | 32, 0 | 65×51 | -1 | normal | всегда | декор |
| K100 | Лианы с бутонами | [spr_kt_roots_03](art/new/spr_kt_roots_03.png) | 1005, 88 | 61, 0 | 123×101 | -1 | normal | всегда | декор |
| K101 | Цветущая глициния | [spr_kt_wisteria_02](art/new/spr_kt_wisteria_02.png) | 1146, 89 | 78, 0 | 156×127 | 1 | normal | всегда | декор |
| K102 | Гирлянда колокольчиков | [spr_kt_bells_03](art/new/spr_kt_bells_03.png) | 1304, 57 | 44, 0 | 88×69 | 1 | normal | всегда | декор |
| K103 | Лианы с бутонами | [spr_kt_roots_04](art/new/spr_kt_roots_04.png) | 1410, 45 | 45, 0 | 90×74 | -1 | normal | всегда | декор |
| K104 | Гирлянда колокольчиков | [spr_kt_bells_04](art/new/spr_kt_bells_04.png) | 1553, 20 | 36, 0 | 71×56 | -1 | normal | всегда | декор |
| K105 | Цветущая глициния | [spr_kt_wisteria_03](art/new/spr_kt_wisteria_03.png) | 1660, 57 | 41, 0 | 82×67 | -1 | normal | всегда | декор |
| K106 | Гирлянда колокольчиков | [spr_kt_bells_05](art/new/spr_kt_bells_05.png) | 1774, 22 | 34, 0 | 67×53 | 1 | normal | всегда | декор |
| K107 | Цветущая глициния | [spr_kt_wisteria_04](art/new/spr_kt_wisteria_04.png) | 1909, 26 | 57, 0 | 114×93 | -1 | normal | всегда | декор |
| K108 | Лианы с бутонами | [spr_kt_roots_05](art/new/spr_kt_roots_05.png) | 2090, 44 | 71, 0 | 144×118 | -1 | normal | всегда | декор |
| K109 | Гирлянда колокольчиков | [spr_kt_bells_06](art/new/spr_kt_bells_06.png) | 2290, 43 | 50, 0 | 101×80 | 1 | normal | всегда | декор |
| K110 | Цветущая глициния | [spr_kt_wisteria_05](art/new/spr_kt_wisteria_05.png) | 2555, 42 | 70, 0 | 140×114 | -1 | normal | всегда | декор |
| K111 | Сталактиты свода | [spr_kt_vault_19](art/new/spr_kt_vault_19.png) | -5, -41 | 83, 0 | 166×108 | 1 | normal | всегда | декор |
| K112 | Сталактиты свода | [spr_kt_vault_20](art/new/spr_kt_vault_20.png) | 129, -20 | 59, 0 | 119×77 | -1 | normal | всегда | декор |
| K113 | Сталактиты свода | [spr_kt_vault_21](art/new/spr_kt_vault_21.png) | 225, -36 | 60, 0 | 121×78 | 1 | normal | всегда | декор |
| K114 | Сталактиты свода | [spr_kt_vault_22](art/new/spr_kt_vault_22.png) | 323, -36 | 85, 0 | 169×110 | -1 | normal | всегда | декор |
| K115 | Сталактиты свода | [spr_kt_vault_23](art/new/spr_kt_vault_23.png) | 460, -50 | 96, 0 | 193×125 | 1 | normal | всегда | декор |
| K116 | Сталактиты свода | [spr_kt_vault_24](art/new/spr_kt_vault_24.png) | 616, -51 | 69, 0 | 139×90 | -1 | normal | всегда | декор |
| K117 | Сталактиты свода | [spr_kt_vault_25](art/new/spr_kt_vault_25.png) | 728, -17 | 68, 0 | 137×89 | 1 | normal | всегда | декор |
| K118 | Сталактиты свода | [spr_kt_vault_26](art/new/spr_kt_vault_26.png) | 839, -31 | 89, 0 | 178×116 | -1 | normal | всегда | декор |
| K119 | Сталактиты свода | [spr_kt_vault_27](art/new/spr_kt_vault_27.png) | 984, -46 | 93, 0 | 185×121 | 1 | normal | всегда | декор |
| K120 | Сталактиты свода | [spr_kt_vault_28](art/new/spr_kt_vault_28.png) | 1134, -40 | 88, 0 | 176×115 | -1 | normal | всегда | декор |
| K121 | Сталактиты свода | [spr_kt_vault_29](art/new/spr_kt_vault_29.png) | 1277, -32 | 84, 0 | 167×109 | 1 | normal | всегда | декор |
| K122 | Сталактиты свода | [spr_kt_vault_28](art/new/spr_kt_vault_28.png) | 1413, -98 | 88, 0 | 176×115 | -1 | normal | всегда | декор |
| K123 | Сталактиты свода | [spr_kt_vault_20](art/new/spr_kt_vault_20.png) | 1556, -63 | 59, 0 | 119×77 | 1 | normal | всегда | декор |
| K124 | Сталактиты свода | [spr_kt_vault_30](art/new/spr_kt_vault_30.png) | 1652, -88 | 79, 0 | 158×103 | -1 | normal | всегда | декор |
| K125 | Сталактиты свода | [spr_kt_vault_31](art/new/spr_kt_vault_31.png) | 1780, -89 | 76, 0 | 153×99 | 1 | normal | всегда | декор |
| K126 | Сталактиты свода | [spr_kt_vault_32](art/new/spr_kt_vault_32.png) | 1904, -89 | 104, 0 | 207×135 | -1 | normal | всегда | декор |
| K127 | Сталактиты свода | [spr_kt_vault_26](art/new/spr_kt_vault_26.png) | 2072, -80 | 89, 0 | 178×116 | 1 | normal | всегда | декор |
| K128 | Сталактиты свода | [spr_kt_vault_33](art/new/spr_kt_vault_33.png) | 2217, -96 | 82, 0 | 164×106 | -1 | normal | всегда | декор |
| K129 | Сталактиты свода | [spr_kt_vault_34](art/new/spr_kt_vault_34.png) | 2350, -82 | 91, 0 | 182×118 | 1 | normal | всегда | декор |
| K130 | Сталактиты свода | [spr_kt_vault_35](art/new/spr_kt_vault_35.png) | 2497, -87 | 74, 0 | 148×96 | -1 | normal | всегда | декор |
| K131 | Сталактиты свода | [spr_kt_vault_36](art/new/spr_kt_vault_36.png) | 2617, -79 | 72, 0 | 144×94 | 1 | normal | всегда | декор |

## Потолочный свет · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K132 | Луч из свода | [spr_kt_ray_296](art/fx/spr_kt_ray_296.png) | 296, 124 | 149, 0 | 177×307 | 1 | add | всегда | свет |
| K133 | Луч из свода | [spr_kt_ray_658](art/fx/spr_kt_ray_658.png) | 658, 114 | 29, 0 | 174×309 | 1 | add | всегда | свет |
| K134 | Луч из свода | [spr_kt_ray_688](art/fx/spr_kt_ray_688.png) | 688, 112 | 8, 0 | 125×334 | 1 | add | всегда | свет |
| K135 | Луч из свода | [spr_kt_ray_1644](art/fx/spr_kt_ray_1644.png) | 1644, 52 | 84, 0 | 117×293 | 1 | add | всегда | свет |
| K136 | Луч из свода | [spr_kt_ray_1673](art/fx/spr_kt_ray_1673.png) | 1673, 53 | 33, 0 | 113×347 | 1 | add | всегда | свет |
| K137 | Луч из свода | [spr_kt_ray_1665](art/fx/spr_kt_ray_1665.png) | 1665, 60 | 5, 0 | 31×137 | 1 | add | всегда | свет |
| K138 | Луч из свода | [spr_kt_ray_2418](art/fx/spr_kt_ray_2418.png) | 2418, 70 | 102, 0 | 116×359 | 1 | add | всегда | свет |
| K139 | Свет в трещине свода | [spr_kt_crack](art/fx/spr_kt_crack.png) | 1660, 70 | 46, 70 | 95×146 | 1 | add | всегда | свет |
| K140 | Магическая пыль · 1 | [spr_kt_dust_1](art/fx/spr_kt_dust_1.png) | 8, 147 | 0, 0 | 862×297 | 1 | add | всегда | свет |
| K141 | Магическая пыль · 2 | [spr_kt_dust_2](art/fx/spr_kt_dust_2.png) | 879, 107 | 0, 0 | 857×334 | 1 | add | всегда | свет |
| K142 | Магическая пыль · 3 | [spr_kt_dust_3](art/fx/spr_kt_dust_3.png) | 1736, 106 | 0, 0 | 847×296 | 1 | add | всегда | свет |

## Печать доброты · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K143 | Ореол печати | [spr_kt_halo](art/fx/spr_kt_halo.png) | 1660, 216 | 135, 135 | 271×271 | 1 | add | всегда | свет |
| K144 | Основа печати | [spr_kt_disc](art/fx/spr_kt_disc.png) | 1660, 216 | 77, 77 | 155×155 | 1 | normal | всегда | тень |
| K145 | Руническое кольцо | [spr_kt_seal](art/fx/spr_kt_seal.png) | 1660, 216 | 102, 102 | 205×205 | 1 | add | всегда | свет |
| K146 | Зарево сердца | [spr_kt_blush](art/fx/spr_kt_blush.png) | 1660, 216 | 61, 61 | 123×123 | 1 | add | всегда | свет |
| K147 | Крылатое сердце | [spr_kt_heart](art/new/spr_kt_heart.png) | 1660, 244 | 38, 54 | 77×54 | 1 | normal | всегда | декор |
| K148 | Блик на сердце | [spr_kt_facet](art/fx/spr_kt_facet.png) | 1660, 216 | 29, 29 | 59×59 | 1 | add | всегда | свет |

## Мотыльки · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K149 | Золотой мотылёк | [spr_kt_moth](art/new/spr_kt_moth.png) | 190, 330 | 9, 10 | 18×10 | 1 | normal | всегда | декор |
| K150 | Отсвет мотыльков | [spr_kt_moth_fire_190](art/fx/spr_kt_moth_fire_190.png) | 190, 325 | 35, 35 | 71×71 | 1 | add | всегда | свет |
| K151 | Три золотых мотылька | [spr_kt_moths](art/new/spr_kt_moths.png) | 610, 267 | 38, 58 | 76×58 | 1 | normal | всегда | декор |
| K152 | Отсвет мотыльков | [spr_kt_moth_fire_610](art/fx/spr_kt_moth_fire_610.png) | 610, 242 | 109, 109 | 219×219 | 1 | add | всегда | свет |
| K153 | Золотой мотылёк | [spr_kt_moth](art/new/spr_kt_moth.png) | 747, 321 | 9, 10 | 18×10 | -1 | normal | всегда | декор |
| K154 | Отсвет мотыльков | [spr_kt_moth_fire_747](art/fx/spr_kt_moth_fire_747.png) | 747, 316 | 35, 35 | 71×71 | 1 | add | всегда | свет |
| K155 | Золотой мотылёк | [spr_kt_moth_02](art/new/spr_kt_moth_02.png) | 1230, 364 | 7, 8 | 14×8 | 1 | normal | всегда | декор |
| K156 | Отсвет мотыльков | [spr_kt_moth_fire_1230](art/fx/spr_kt_moth_fire_1230.png) | 1230, 360 | 31, 31 | 63×63 | 1 | add | всегда | свет |
| K157 | Золотой мотылёк | [spr_kt_moth_03](art/new/spr_kt_moth_03.png) | 1473, 286 | 8, 10 | 17×10 | -1 | normal | всегда | декор |
| K158 | Отсвет мотыльков | [spr_kt_moth_fire_1473](art/fx/spr_kt_moth_fire_1473.png) | 1473, 281 | 35, 35 | 71×71 | 1 | add | всегда | свет |
| K159 | Три золотых мотылька | [spr_kt_moths_02](art/new/spr_kt_moths_02.png) | 1816, 270 | 22, 35 | 46×35 | 1 | normal | всегда | декор |
| K160 | Отсвет мотыльков | [spr_kt_moth_fire_1816](art/fx/spr_kt_moth_fire_1816.png) | 1816, 255 | 72, 72 | 145×145 | 1 | add | всегда | свет |
| K161 | Золотой мотылёк | [spr_kt_moth_04](art/new/spr_kt_moth_04.png) | 2010, 369 | 7, 9 | 15×9 | -1 | normal | всегда | декор |
| K162 | Отсвет мотыльков | [spr_kt_moth_fire_2010](art/fx/spr_kt_moth_fire_2010.png) | 2010, 365 | 31, 31 | 63×63 | 1 | add | всегда | свет |
| K163 | Три золотых мотылька | [spr_kt_moths_03](art/new/spr_kt_moths_03.png) | 2399, 337 | 28, 44 | 58×44 | -1 | normal | всегда | декор |
| K164 | Отсвет мотыльков | [spr_kt_moth_fire_2399](art/fx/spr_kt_moth_fire_2399.png) | 2399, 318 | 87, 87 | 175×175 | 1 | add | всегда | свет |
| K165 | Золотая пыльца | [spr_kt_track_1](art/fx/spr_kt_track_1.png) | 59, 294 | 0, 0 | 125×65 | 1 | add | всегда | свет |
| K166 | Золотая пыльца | [spr_kt_track_2](art/fx/spr_kt_track_2.png) | 496, 224 | 0, 0 | 116×92 | 1 | add | всегда | свет |
| K167 | Золотая пыльца | [spr_kt_track_3](art/fx/spr_kt_track_3.png) | 623, 247 | 0, 0 | 122×90 | 1 | add | всегда | свет |
| K168 | Золотая пыльца | [spr_kt_track_4](art/fx/spr_kt_track_4.png) | 615, 292 | 0, 0 | 120×90 | 1 | add | всегда | свет |
| K169 | Золотая пыльца | [spr_kt_track_5](art/fx/spr_kt_track_5.png) | 1441, 281 | 0, 0 | 36×33 | 1 | add | всегда | свет |
| K170 | Золотая пыльца | [spr_kt_track_6](art/fx/spr_kt_track_6.png) | 1757, 245 | 0, 0 | 67×37 | 1 | add | всегда | свет |
| K171 | Золотая пыльца | [spr_kt_track_7](art/fx/spr_kt_track_7.png) | 2394, 317 | 0, 0 | 108×88 | 1 | add | всегда | свет |

## Каменные уступы · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K172 | Кронштейн уступа | [spr_kt_brace](art/new/spr_kt_brace.png) | 1410, 437 | 23, 0 | 47×26 | 1 | normal | всегда | декор |
| K173 | Уступ 1 | [spr_kt_ledge_0](art/ground/spr_kt_ledge_0.png) | 1380, 422 | 0, 3 | 60×28 | 1 | normal | всегда | кладка |
| K174 | Кронштейн уступа | [spr_kt_brace](art/new/spr_kt_brace.png) | 1470, 391 | 23, 0 | 47×26 | 1 | normal | всегда | декор |
| K175 | Уступ 2 | [spr_kt_ledge_1](art/ground/spr_kt_ledge_1.png) | 1440, 376 | 0, 3 | 60×28 | 1 | normal | всегда | кладка |
| K176 | Кронштейн уступа | [spr_kt_brace_02](art/new/spr_kt_brace_02.png) | 1532, 343 | 33, 0 | 66×37 | 1 | normal | всегда | декор |
| K177 | Кронштейн уступа | [spr_kt_brace_02](art/new/spr_kt_brace_02.png) | 1665, 343 | 33, 0 | 66×37 | 1 | normal | всегда | декор |
| K178 | Кронштейн уступа | [spr_kt_brace_02](art/new/spr_kt_brace_02.png) | 1798, 343 | 33, 0 | 66×37 | 1 | normal | всегда | декор |
| K179 | Уступ 3 | [spr_kt_ledge_2](art/ground/spr_kt_ledge_2.png) | 1500, 330 | 0, 3 | 330×28 | 1 | normal | всегда | кладка |
| K180 | Кронштейн уступа | [spr_kt_brace](art/new/spr_kt_brace.png) | 1860, 415 | 23, 0 | 47×26 | 1 | normal | всегда | декор |
| K181 | Уступ 4 | [spr_kt_ledge_3](art/ground/spr_kt_ledge_3.png) | 1830, 400 | 0, 3 | 60×28 | 1 | normal | всегда | кладка |
| K182 | Золотая подвеска | [spr_kt_charm_0](art/new/spr_kt_charm_0.png) | 1539, 346 | 0, 0 | 120×27 | 1 | normal | всегда | декор |
| K183 | Золотая подвеска | [spr_kt_charm_1](art/new/spr_kt_charm_1.png) | 1672, 346 | 0, 0 | 120×27 | 1 | normal | всегда | декор |
| K184 | Гирлянда колокольчиков | [spr_kt_bells_07](art/new/spr_kt_bells_07.png) | 1548, 349 | 26, 0 | 52×41 | 1 | normal | всегда | декор |
| K185 | Гирлянда колокольчиков | [spr_kt_bells_07](art/new/spr_kt_bells_07.png) | 1783, 349 | 26, 0 | 52×41 | -1 | normal | всегда | декор |

## Декор на земле · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K186 | Скальные пики | [spr_kt_stalag_big](art/variants/spr_kt_stalag_big.png) | 82, 470 | 30, 70 | 61×70 | 1 | normal | всегда | вариант из игры |
| K187 | Морской папоротник | [spr_kt_fern](art/new/spr_kt_fern.png) | 36, 470 | 56, 95 | 113×95 | 1 | normal | всегда | декор |
| K188 | Кристаллы аметиста | [spr_kt_jewel](art/new/spr_kt_jewel.png) | 108, 470 | 25, 49 | 49×49 | -1 | normal | всегда | декор |
| K189 | Камни | [spr_kt_rock_small](art/variants/spr_kt_rock_small.png) | 161, 470 | 16, 24 | 33×24 | 1 | normal | всегда | вариант из игры |
| K190 | Синие грибы | [spr_kt_shroom](art/new/spr_kt_shroom.png) | 139, 470 | 13, 22 | 26×22 | -1 | normal | всегда | декор |
| K191 | Группа свечей | [spr_kt_candles](art/new/spr_kt_candles.png) | 190, 470 | 10, 19 | 21×19 | 1 | normal | всегда | декор |
| K192 | Камни | [spr_kt_rock_small_02](art/variants/spr_kt_rock_small_02.png) | 275, 470 | 11, 16 | 23×16 | 1 | normal | всегда | вариант из игры |
| K193 | Морской папоротник | [spr_kt_fern_02](art/new/spr_kt_fern_02.png) | 415, 470 | 37, 63 | 75×63 | -1 | normal | всегда | декор |
| K194 | Пещерные лилии | [spr_kt_lilies](art/new/spr_kt_lilies.png) | 454, 470 | 33, 44 | 66×44 | 1 | normal | всегда | декор |
| K195 | Камни | [spr_kt_rock_small_03](art/variants/spr_kt_rock_small_03.png) | 504, 470 | 9, 13 | 19×13 | 1 | normal | всегда | вариант из игры |
| K196 | Группа свечей | [spr_kt_candles_02](art/new/spr_kt_candles_02.png) | 534, 470 | 15, 27 | 30×27 | 1 | normal | всегда | декор |
| K197 | Колонна с цветами | [spr_kt_rosepillar](art/new/spr_kt_rosepillar.png) | 624, 470 | 34, 94 | 68×95 | 1 | normal | всегда | декор |
| K198 | Морской папоротник | [spr_kt_fern_03](art/new/spr_kt_fern_03.png) | 685, 470 | 30, 51 | 61×51 | -1 | normal | всегда | декор |
| K199 | Кристаллы аметиста | [spr_kt_jewel_02](art/new/spr_kt_jewel_02.png) | 662, 470 | 12, 24 | 24×24 | 1 | normal | всегда | декор |
| K200 | Группа свечей | [spr_kt_candles](art/new/spr_kt_candles.png) | 618, 387 | 10, 19 | 21×19 | 1 | normal | всегда | декор |
| K201 | Валун | [spr_kt_rock_big](art/variants/spr_kt_rock_big.png) | 781, 470 | 22, 34 | 44×34 | 1 | normal | всегда | вариант из игры |
| K202 | Пещерные лилии | [spr_kt_lilies_02](art/new/spr_kt_lilies_02.png) | 763, 470 | 24, 32 | 49×32 | -1 | normal | всегда | декор |
| K203 | Синие грибы | [spr_kt_shroom_02](art/new/spr_kt_shroom_02.png) | 855, 470 | 14, 25 | 30×25 | 1 | normal | всегда | декор |
| K204 | Морской папоротник | [spr_kt_fern_04](art/new/spr_kt_fern_04.png) | 939, 470 | 50, 85 | 101×85 | 1 | normal | всегда | декор |
| K205 | Малый кристалл | [spr_cave_deco_crystal_small](references/game/spr_cave_deco_crystal_small.png) | 973, 470 | 11, 19 | 23×19 | 1 | normal | всегда | игра |
| K206 | Камни | [spr_kt_rock_small_04](art/variants/spr_kt_rock_small_04.png) | 1017, 470 | 16, 24 | 33×24 | 1 | normal | всегда | вариант из игры |
| K207 | Скальные пики | [spr_kt_stalag_big_02](art/variants/spr_kt_stalag_big_02.png) | 1164, 470 | 35, 80 | 70×80 | 1 | normal | всегда | вариант из игры |
| K208 | Морской папоротник | [spr_kt_fern_05](art/new/spr_kt_fern_05.png) | 1140, 470 | 53, 90 | 107×90 | -1 | normal | всегда | декор |
| K209 | Пещерные лилии | [spr_kt_lilies_03](art/new/spr_kt_lilies_03.png) | 1195, 470 | 38, 51 | 76×51 | 1 | normal | всегда | декор |
| K210 | Кристаллы аметиста | [spr_kt_jewel_02](art/new/spr_kt_jewel_02.png) | 1234, 470 | 12, 24 | 24×24 | 1 | normal | всегда | декор |
| K211 | Камни | [spr_kt_rock_small_05](art/variants/spr_kt_rock_small_05.png) | 1254, 470 | 13, 19 | 26×19 | 1 | normal | всегда | вариант из игры |
| K212 | Синие грибы | [spr_kt_shroom_03](art/new/spr_kt_shroom_03.png) | 1277, 470 | 15, 27 | 32×27 | 1 | normal | всегда | декор |
| K213 | Группа свечей | [spr_kt_candles_03](art/new/spr_kt_candles_03.png) | 1310, 470 | 10, 18 | 20×18 | 1 | normal | всегда | декор |
| K214 | Камни | [spr_kt_rock_small_06](art/variants/spr_kt_rock_small_06.png) | 1805, 470 | 11, 16 | 23×16 | -1 | normal | всегда | вариант из игры |
| K215 | Группа свечей | [spr_kt_candles_03](art/new/spr_kt_candles_03.png) | 1820, 470 | 10, 18 | 20×18 | 1 | normal | всегда | декор |
| K216 | Сталагмиты | [spr_kt_stalag_small](art/variants/spr_kt_stalag_small.png) | 1927, 470 | 25, 53 | 49×53 | -1 | normal | всегда | вариант из игры |
| K217 | Пещерные лилии | [spr_kt_lilies_04](art/new/spr_kt_lilies_04.png) | 1947, 470 | 32, 42 | 64×42 | -1 | normal | всегда | декор |
| K218 | Кристаллы аметиста | [spr_kt_jewel_03](art/new/spr_kt_jewel_03.png) | 1907, 470 | 14, 29 | 29×29 | -1 | normal | всегда | декор |
| K219 | Синие грибы | [spr_kt_shroom](art/new/spr_kt_shroom.png) | 1990, 470 | 13, 22 | 26×22 | 1 | normal | всегда | декор |
| K220 | Морской папоротник | [spr_kt_fern_06](art/new/spr_kt_fern_06.png) | 2109, 470 | 59, 99 | 118×99 | -1 | normal | всегда | декор |
| K221 | Камни | [spr_kt_rock_small_07](art/variants/spr_kt_rock_small_07.png) | 2046, 470 | 14, 21 | 29×21 | 1 | normal | всегда | вариант из игры |
| K222 | Группа свечей | [spr_kt_candles_02](art/new/spr_kt_candles_02.png) | 2156, 470 | 15, 27 | 30×27 | 1 | normal | всегда | декор |
| K223 | Колонна с цветами | [spr_kt_rosepillar_02](art/new/spr_kt_rosepillar_02.png) | 2257, 470 | 36, 102 | 73×102 | -1 | normal | всегда | декор |
| K224 | Группа свечей | [spr_kt_candles_04](art/new/spr_kt_candles_04.png) | 2265, 381 | 12, 22 | 25×22 | 1 | normal | всегда | декор |
| K225 | Валун | [spr_kt_rock_big_02](art/variants/spr_kt_rock_big_02.png) | 2209, 470 | 20, 31 | 40×31 | 1 | normal | всегда | вариант из игры |
| K226 | Кристаллы аметиста | [spr_kt_jewel_04](art/new/spr_kt_jewel_04.png) | 2225, 470 | 19, 38 | 38×38 | 1 | normal | всегда | декор |
| K227 | Пещерные лилии | [spr_kt_lilies_05](art/new/spr_kt_lilies_05.png) | 2295, 470 | 22, 29 | 44×29 | 1 | normal | всегда | декор |
| K228 | Морской папоротник | [spr_kt_fern_07](art/new/spr_kt_fern_07.png) | 2426, 470 | 43, 74 | 88×74 | 1 | normal | всегда | декор |
| K229 | Синие грибы | [spr_kt_shroom_04](art/new/spr_kt_shroom_04.png) | 2392, 470 | 15, 25 | 30×25 | 1 | normal | всегда | декор |
| K230 | Кристаллы аметиста | [spr_kt_jewel_05](art/new/spr_kt_jewel_05.png) | 2459, 470 | 18, 37 | 37×37 | -1 | normal | всегда | декор |
| K231 | Группа свечей | [spr_kt_candles_05](art/new/spr_kt_candles_05.png) | 2486, 470 | 9, 17 | 19×17 | 1 | normal | всегда | декор |
| K232 | Пещерные лилии | [spr_kt_lilies_06](art/new/spr_kt_lilies_06.png) | 2590, 470 | 26, 35 | 53×35 | -1 | normal | всегда | декор |

## Опорные предметы игры · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K233 | Розовый гриб | [spr_cave_deco_mush_a](references/game/spr_cave_deco_mush_a.png) | 300, 470 | 15, 20 | 31×20 | 1 | normal | всегда | игра |
| K234 | Золотой цветок | [spr_cave_deco_flower](references/game/spr_cave_deco_flower.png) | 820, 470 | 17, 25 | 34×25 | 1 | normal | всегда | игра |
| K235 | Грибы у арки | [spr_cave_deco_mush_c](references/game/spr_cave_deco_mush_c.png) | 1100, 470 | 14, 18 | 28×18 | 1 | normal | всегда | игра |
| K236 | Столб для верёвки | [spr_cave_deco_pillar](references/game/spr_cave_deco_pillar.png) | 1350, 470 | 30, 66 | 61×66 | 1 | normal | всегда | игра |
| K237 | Сиреневая друза | [spr_cave_deco_crystal_mid](references/game/spr_cave_deco_crystal_mid.png) | 2080, 470 | 18, 34 | 36×34 | 1 | normal | всегда | игра |
| K238 | Раковина | [spr_cave_deco_shell](references/game/spr_cave_deco_shell.png) | 2340, 470 | 13, 19 | 26×19 | 1 | normal | всегда | игра |
| K239 | Проход к Хранителю | [spr_kt_arch](art/variants/spr_kt_arch.png) | 2540, 470 | 70, 104 | 141×104 | 1 | normal | всегда | вариант из игры |
| K240 | Обручи опорного столба | [spr_kt_bands](art/new/spr_kt_bands.png) | 1350, 470 | 30, 66 | 61×66 | 1 | normal | всегда | декор |

## Ореолы у пола · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K241 | Свет у пола | [spr_kt_light_136](art/fx/spr_kt_light_136.png) | 136, 459 | 60, 51 | 121×103 | 1 | add | всегда | свет |
| K242 | Свет у пола | [spr_kt_light_110](art/fx/spr_kt_light_110.png) | 110, 442 | 65, 56 | 131×113 | 1 | add | всегда | свет |
| K243 | Свет у пола | [spr_kt_light_190](art/fx/spr_kt_light_190.png) | 190, 456 | 50, 41 | 101×83 | 1 | add | всегда | свет |
| K244 | Свет у пола | [spr_kt_light_303](art/fx/spr_kt_light_303.png) | 303, 459 | 48, 39 | 97×81 | 1 | add | всегда | свет |
| K245 | Свет у пола | [spr_kt_light_451](art/fx/spr_kt_light_451.png) | 451, 450 | 55, 47 | 111×95 | 1 | add | всегда | свет |
| K246 | Свет у пола | [spr_kt_light_532](art/fx/spr_kt_light_532.png) | 532, 450 | 64, 55 | 129×111 | 1 | add | всегда | свет |
| K247 | Свет у пола | [spr_kt_light_619](art/fx/spr_kt_light_619.png) | 619, 374 | 60, 51 | 121×103 | 1 | add | всегда | свет |
| K248 | Свет у пола | [spr_kt_light_662](art/fx/spr_kt_light_662.png) | 662, 458 | 58, 49 | 117×99 | 1 | add | всегда | свет |
| K249 | Свет у пола | [spr_kt_light_850](art/fx/spr_kt_light_850.png) | 850, 455 | 54, 45 | 109×91 | 1 | add | всегда | свет |
| K250 | Свет у пола | [spr_kt_light_1099](art/fx/spr_kt_light_1099.png) | 1099, 459 | 44, 36 | 89×78 | 1 | add | всегда | свет |
| K251 | Свет у пола | [spr_kt_light_1198](art/fx/spr_kt_light_1198.png) | 1198, 445 | 66, 57 | 133×115 | 1 | add | всегда | свет |
| K252 | Свет у пола | [spr_kt_light_1234](art/fx/spr_kt_light_1234.png) | 1234, 453 | 47, 38 | 95×80 | 1 | add | всегда | свет |
| K253 | Свет у пола | [spr_kt_light_1275](art/fx/spr_kt_light_1275.png) | 1275, 455 | 50, 41 | 101×83 | 1 | add | всегда | свет |
| K254 | Свет у пола | [spr_kt_light_1310](art/fx/spr_kt_light_1310.png) | 1310, 456 | 51, 42 | 103×85 | 1 | add | всегда | свет |
| K255 | Свет у пола | [spr_kt_light_1818](art/fx/spr_kt_light_1818.png) | 1818, 456 | 53, 44 | 107×89 | 1 | add | всегда | свет |
| K256 | Свет у пола | [spr_kt_light_1908](art/fx/spr_kt_light_1908.png) | 1908, 454 | 51, 42 | 103×85 | 1 | add | всегда | свет |
| K257 | Свет у пола | [spr_kt_light_1946](art/fx/spr_kt_light_1946.png) | 1946, 450 | 62, 53 | 125×107 | 1 | add | всегда | свет |
| K258 | Свет у пола | [spr_kt_light_1990](art/fx/spr_kt_light_1990.png) | 1990, 455 | 48, 39 | 97×81 | 1 | add | всегда | свет |
| K259 | Свет у пола | [spr_kt_light_2080](art/fx/spr_kt_light_2080.png) | 2080, 454 | 67, 58 | 135×117 | 1 | add | всегда | свет |
| K260 | Свет у пола | [spr_kt_light_2156](art/fx/spr_kt_light_2156.png) | 2156, 449 | 64, 55 | 129×111 | 1 | add | всегда | свет |
| K261 | Свет у пола | [spr_kt_light_2267](art/fx/spr_kt_light_2267.png) | 2267, 367 | 57, 49 | 115×99 | 1 | add | всегда | свет |
| K262 | Свет у пола | [spr_kt_light_2224](art/fx/spr_kt_light_2224.png) | 2224, 452 | 58, 50 | 117×101 | 1 | add | всегда | свет |
| K263 | Свет у пола | [spr_kt_light_2393](art/fx/spr_kt_light_2393.png) | 2393, 456 | 43, 34 | 87×76 | 1 | add | всегда | свет |
| K264 | Свет у пола | [spr_kt_light_2459](art/fx/spr_kt_light_2459.png) | 2459, 455 | 53, 44 | 107×89 | 1 | add | всегда | свет |
| K265 | Свет у пола | [spr_kt_light_2486](art/fx/spr_kt_light_2486.png) | 2486, 456 | 45, 36 | 91×78 | 1 | add | всегда | свет |

## Выход к Хранителю · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K266 | Синяя глубина прохода | [spr_kt_threshold](art/fx/spr_kt_threshold.png) | 2540, 439 | 29, 50 | 59×101 | 1 | normal | всегда | тень |
| K267 | Просвет в арке | [spr_kt_portal](art/fx/spr_kt_portal.png) | 2540, 439 | 94, 106 | 146×189 | 1 | add | всегда | свет |
| K268 | Знамя доброты | [spr_kt_pennant_02](art/new/spr_kt_pennant_02.png) | 1079, 423 | 28, 70 | 57×70 | 1 | normal | всегда | декор |

## Передний план · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K269 | Вкрапления в камне · 1 | [spr_kt_chips_1](art/ground/spr_kt_chips_1.png) | 1, 477 | 0, 0 | 853×57 | 1 | normal | всегда | кладка |
| K270 | Вкрапления в камне · 2 | [spr_kt_chips_2](art/ground/spr_kt_chips_2.png) | 871, 477 | 0, 0 | 667×54 | 1 | normal | всегда | кладка |
| K271 | Вкрапления в камне · 3 | [spr_kt_chips_3](art/ground/spr_kt_chips_3.png) | 1775, 477 | 0, 0 | 816×55 | 1 | normal | всегда | кладка |
| K272 | Морской папоротник | [spr_kt_fern_08](art/new/spr_kt_fern_08.png) | -3, 549 | 73, 125 | 148×125 | 1 | normal | всегда | декор |
| K273 | Морской папоротник | [spr_kt_fern_09](art/new/spr_kt_fern_09.png) | 107, 557 | 50, 85 | 101×85 | -1 | normal | всегда | декор |
| K274 | Морской папоротник | [spr_kt_fern_10](art/new/spr_kt_fern_10.png) | 208, 568 | 42, 72 | 86×72 | 1 | normal | всегда | декор |
| K275 | Морской папоротник | [spr_kt_fern_11](art/new/spr_kt_fern_11.png) | 481, 562 | 55, 93 | 111×94 | 1 | normal | всегда | декор |
| K276 | Морской папоротник | [spr_kt_fern_12](art/new/spr_kt_fern_12.png) | 554, 559 | 60, 101 | 120×101 | -1 | normal | всегда | декор |
| K277 | Морской папоротник | [spr_kt_fern_13](art/new/spr_kt_fern_13.png) | 736, 554 | 36, 60 | 72×60 | -1 | normal | всегда | декор |
| K278 | Морской папоротник | [spr_kt_fern_14](art/new/spr_kt_fern_14.png) | 887, 567 | 50, 85 | 101×85 | 1 | normal | всегда | декор |
| K279 | Морской папоротник | [spr_kt_fern_15](art/new/spr_kt_fern_15.png) | 1060, 571 | 58, 99 | 117×99 | -1 | normal | всегда | декор |
| K280 | Морской папоротник | [spr_kt_fern_16](art/new/spr_kt_fern_16.png) | 1141, 550 | 62, 105 | 124×105 | -1 | normal | всегда | декор |
| K281 | Морской папоротник | [spr_kt_fern_17](art/new/spr_kt_fern_17.png) | 1258, 567 | 43, 74 | 88×74 | 1 | normal | всегда | декор |
| K282 | Морской папоротник | [spr_kt_fern_18](art/new/spr_kt_fern_18.png) | 1393, 555 | 28, 47 | 56×47 | -1 | normal | всегда | декор |
| K283 | Морской папоротник | [spr_kt_fern_19](art/new/spr_kt_fern_19.png) | 1826, 567 | 48, 81 | 96×81 | -1 | normal | всегда | декор |
| K284 | Морской папоротник | [spr_kt_fern_20](art/new/spr_kt_fern_20.png) | 1990, 561 | 55, 93 | 111×94 | -1 | normal | всегда | декор |
| K285 | Морской папоротник | [spr_kt_fern_21](art/new/spr_kt_fern_21.png) | 2082, 548 | 66, 112 | 133×112 | 1 | normal | всегда | декор |
| K286 | Морской папоротник | [spr_kt_fern_22](art/new/spr_kt_fern_22.png) | 2254, 542 | 29, 49 | 59×49 | 1 | normal | всегда | декор |
| K287 | Морской папоротник | [spr_kt_fern_23](art/new/spr_kt_fern_23.png) | 2463, 559 | 51, 87 | 103×87 | 1 | normal | всегда | декор |
| K288 | Морской папоротник | [spr_kt_fern_24](art/new/spr_kt_fern_24.png) | 2572, 552 | 70, 119 | 141×119 | -1 | normal | всегда | декор |
| K289 | Кристаллы аметиста | [spr_kt_jewel_06](art/new/spr_kt_jewel_06.png) | 45, 539 | 17, 34 | 34×34 | 1 | normal | всегда | декор |
| K290 | Отражение самоцвета | [spr_kt_edge_45](art/fx/spr_kt_edge_45.png) | 45, 520 | 45, 46 | 92×66 | 1 | add | всегда | свет |
| K291 | Кристаллы аметиста | [spr_kt_jewel_07](art/new/spr_kt_jewel_07.png) | 508, 543 | 15, 30 | 30×30 | -1 | normal | всегда | декор |
| K292 | Отражение самоцвета | [spr_kt_edge_508](art/fx/spr_kt_edge_508.png) | 508, 524 | 46, 46 | 93×62 | 1 | add | всегда | свет |
| K293 | Кристаллы аметиста | [spr_kt_jewel_08](art/new/spr_kt_jewel_08.png) | 911, 555 | 21, 42 | 42×42 | 1 | normal | всегда | декор |
| K294 | Отражение самоцвета | [spr_kt_edge_911](art/fx/spr_kt_edge_911.png) | 911, 536 | 46, 46 | 93×50 | 1 | add | всегда | свет |
| K295 | Кристаллы аметиста | [spr_kt_jewel_09](art/new/spr_kt_jewel_09.png) | 1182, 544 | 21, 41 | 41×41 | -1 | normal | всегда | декор |
| K296 | Отражение самоцвета | [spr_kt_edge_1182](art/fx/spr_kt_edge_1182.png) | 1182, 525 | 46, 46 | 93×61 | 1 | add | всегда | свет |
| K297 | Кристаллы аметиста | [spr_kt_jewel_10](art/new/spr_kt_jewel_10.png) | 1894, 546 | 17, 33 | 33×33 | -1 | normal | всегда | декор |
| K298 | Отражение самоцвета | [spr_kt_edge_1894](art/fx/spr_kt_edge_1894.png) | 1894, 527 | 46, 46 | 93×59 | 1 | add | всегда | свет |
| K299 | Кристаллы аметиста | [spr_kt_jewel_11](art/new/spr_kt_jewel_11.png) | 2058, 550 | 24, 47 | 47×47 | 1 | normal | всегда | декор |
| K300 | Отражение самоцвета | [spr_kt_edge_2058](art/fx/spr_kt_edge_2058.png) | 2058, 531 | 46, 46 | 93×55 | 1 | add | всегда | свет |
| K301 | Кристаллы аметиста | [spr_kt_jewel_12](art/new/spr_kt_jewel_12.png) | 2532, 548 | 20, 40 | 40×40 | 1 | normal | всегда | декор |
| K302 | Отражение самоцвета | [spr_kt_edge_2532](art/fx/spr_kt_edge_2532.png) | 2532, 529 | 46, 46 | 93×57 | 1 | add | всегда | свет |

## Расщелина · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K303 | Глубина провала | [spr_kt_chasm](art/ground/spr_kt_chasm.png) | 1560, 470 | 0, 0 | 200×70 | 1 | normal | всегда | кладка |
| K304 | Правый край | [spr_kt_bank_r](art/ground/spr_kt_bank_r.png) | 1759, 470 | 8, 9 | 25×79 | 1 | normal | всегда | кладка |
| K305 | Обломки справа | [spr_kt_break_r](art/bridge/spr_kt_break_r.png) | 1759, 470 | 17, 7 | 19×20 | 1 | normal | crack == 2 | настил |
| K306 | Левый край | [spr_kt_bank_l](art/ground/spr_kt_bank_l.png) | 1560, 470 | 16, 9 | 25×79 | 1 | normal | всегда | кладка |
| K307 | Обломки слева | [spr_kt_break_l](art/bridge/spr_kt_break_l.png) | 1560, 470 | 1, 7 | 23×20 | 1 | normal | crack == 2 | настил |
| K308 | Свисающий конец | [spr_kt_frayed](art/bridge/spr_kt_frayed.png) | 1752, 469 | 16, 0 | 18×36 | 1 | normal | crack == 2 | настил |
| K309 | Отсвет снизу | [spr_kt_abyss_glow](art/fx/spr_kt_abyss_glow.png) | 1660, 512 | 121, 107 | 228×135 | 1 | add | всегда | свет |
| K310 | Искры над расщелиной | [spr_kt_abyss_motes](art/fx/spr_kt_abyss_motes.png) | 1660, 480 | 53, 33 | 129×93 | 1 | add | всегда | свет |

## Свет у обрыва · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K311 | Мягкий свет | [spr_kt_aid_1454_453](art/fx/spr_kt_aid_1454_453.png) | 1454, 453 | 128, 128 | 257×215 | 1 | add | lamp_mode | свет |
| K312 | Мягкий свет | [spr_kt_aid_1454_456](art/fx/spr_kt_aid_1454_456.png) | 1454, 456 | 68, 68 | 137×137 | 1 | add | lamp_mode | свет |
| K313 | Мягкий свет | [spr_kt_aid_1352_432](art/fx/spr_kt_aid_1352_432.png) | 1352, 432 | 29, 29 | 59×59 | 1 | add | всегда | свет |
| K314 | Мягкий свет | [spr_kt_aid_1593_496](art/fx/spr_kt_aid_1593_496.png) | 1593, 496 | 60, 60 | 121×104 | 1 | add | T3.theft_done && T3.tish_outcome == "pending" && scene != "pull" | свет |
| K315 | Мягкий свет | [spr_kt_aid_1590_491](art/fx/spr_kt_aid_1590_491.png) | 1590, 491 | 37, 37 | 75×75 | 1 | add | T3.theft_done && T3.tish_outcome == "pending" && scene != "pull" | свет |
| K316 | Свет на земле | [spr_kt_pool](art/fx/spr_kt_pool.png) | 1451, 469 | 77, 22 | 155×45 | 1 | add | lamp_mode | свет |
| K317 | Тень у пола | [spr_kt_shadow_1454](art/fx/spr_kt_shadow_1454.png) | 1454, 469 | 15, 2 | 31×5 | 1 | normal | instance_exists(max_side) | тень |
| K318 | Тень у пола | [spr_kt_shadow_1420](art/fx/spr_kt_shadow_1420.png) | 1420, 469 | 18, 2 | 37×5 | 1 | normal | всегда | тень |
| K319 | Тень у пола | [spr_kt_shadow_1480](art/fx/spr_kt_shadow_1480.png) | 1480, 469 | 13, 2 | 27×5 | 1 | normal | trial3_rescue_n() == 0 | тень |
| K320 | Тень у пола | [spr_kt_shadow_1347](art/fx/spr_kt_shadow_1347.png) | 1347, 469 | 30, 2 | 61×5 | 1 | normal | всегда | тень |

## Предметы спасения · Draw_0

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K321 | Моток у обрыва | [spr_kt_rope](art/bridge/spr_kt_rope.png) | 1480, 470 | 8, 27 | 17×27 | 1 | normal | trial3_rescue_n() == 0 | настил |
| K322 | Тяжёлый ящик | [spr_village_crate](references/game/spr_village_crate.png) | 1420, 470 | 13, 25 | 26×26 | 1 | normal | всегда | игра |

## Макс и фонарь · obj_max_side

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K323 | Фонарик на ремне | [lamp_waist](references/game/lamp_waist.png) | 1448, 455 | 2, 3 | 5×7 | 1 | normal | global.has_lantern && !global.lantern_away | код |
| K324 | Макс | [spr_max_idle_right](references/game/spr_max_idle_right.png) | 1438, 423 | 0, 0 | 32×48 | 1 | normal | instance_exists(max_side) | игра |

## Свет у верёвки · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K325 | Свет фонарика | [spr_kt_lantern](art/fx/spr_kt_lantern.png) | 1448, 455 | 36, 36 | 73×73 | 1 | add | lamp_mode | свет |
| K326 | Отсвет на верёвке | [spr_kt_coil_light](art/fx/spr_kt_coil_light.png) | 1480, 453 | 11, 11 | 23×23 | 1 | add | trial3_rescue_n() == 0 | свет |
| K327 | Корень над обрывом | [spr_kt_root](art/bridge/spr_kt_root.png) | 1560, 478 | 6, 5 | 33×28 | 1 | normal | всегда | настил |

## Тиш у обрыва · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K328 | Тиш на корне | [spr_tish_5](references/game/spr_tish_5.png) | 1594, 512 | 20, 37 | 40×38 | -1 | normal | T3.theft_done && T3.tish_outcome == "pending" && scene != "pull" | игра |
| K329 | Ветка у лапки | [spr_kt_grip](art/bridge/spr_kt_grip.png) | 1581, 497 | 2, 3 | 5×6 | 1 | normal | T3.theft_done && T3.tish_outcome == "pending" && scene != "pull" | настил |
| K330 | Блик у лапки | [spr_kt_paw](art/fx/spr_kt_paw.png) | 1583, 496 | 17, 17 | 35×35 | 1 | add | T3.theft_done && T3.tish_outcome == "pending" && scene != "pull" | свет |
| K331 | Звёзды у края | [spr_kt_rim](art/fx/spr_kt_rim.png) | 1594, 493 | 60, 47 | 91×82 | 1 | add | всегда | свет |

## Огни фонарей · Draw_73

| ID | Элемент | PNG | X, Y | Опора | Размер | X-масштаб | Режим | Условие | Источник |
|---|---|---|---:|---:|---:|---:|---|---|---|
| K332 | Тёплый огонь | [spr_kt_lamp_light_63](art/fx/spr_kt_lamp_light_63.png) | 63, 293 | 63, 103 | 167×207 | 1 | add | всегда | свет |
| K333 | Тёплый огонь | [spr_kt_lamp_light_285](art/fx/spr_kt_lamp_light_285.png) | 285, 216 | 66, 66 | 133×133 | 1 | add | всегда | свет |
| K334 | Тёплый огонь | [spr_kt_lamp_light_526](art/fx/spr_kt_lamp_light_526.png) | 526, 290 | 77, 77 | 155×155 | 1 | add | всегда | свет |
| K335 | Тёплый огонь | [spr_kt_lamp_light_877](art/fx/spr_kt_lamp_light_877.png) | 877, 235 | 69, 69 | 139×139 | 1 | add | всегда | свет |
| K336 | Тёплый огонь | [spr_kt_lamp_light_1076](art/fx/spr_kt_lamp_light_1076.png) | 1076, 302 | 88, 88 | 177×177 | 1 | add | всегда | свет |
| K337 | Тёплый огонь | [spr_kt_lamp_light_1269](art/fx/spr_kt_lamp_light_1269.png) | 1269, 277 | 91, 91 | 183×183 | 1 | add | всегда | свет |
| K338 | Тёплый огонь | [spr_kt_lamp_light_1321](art/fx/spr_kt_lamp_light_1321.png) | 1321, 220 | 65, 65 | 131×131 | 1 | add | всегда | свет |
| K339 | Тёплый огонь | [spr_kt_lamp_light_1972](art/fx/spr_kt_lamp_light_1972.png) | 1972, 237 | 81, 81 | 163×163 | 1 | add | всегда | свет |
| K340 | Тёплый огонь | [spr_kt_lamp_light_2042](art/fx/spr_kt_lamp_light_2042.png) | 2042, 302 | 96, 96 | 193×193 | 1 | add | всегда | свет |
| K341 | Тёплый огонь | [spr_kt_lamp_light_2211](art/fx/spr_kt_lamp_light_2211.png) | 2211, 265 | 64, 64 | 129×129 | 1 | add | всегда | свет |
| K342 | Тёплый огонь | [spr_kt_lamp_light_2420](art/fx/spr_kt_lamp_light_2420.png) | 2420, 225 | 79, 79 | 159×159 | 1 | add | всегда | свет |
| K343 | Сияние свода · 1 | [spr_kt_canopy_1](art/fx/spr_kt_canopy_1.png) | 80, 115 | 0, 0 | 727×71 | 1 | add | всегда | свет |
| K344 | Сияние свода · 2 | [spr_kt_canopy_2](art/fx/spr_kt_canopy_2.png) | 973, 65 | 0, 0 | 835×121 | 1 | add | всегда | свет |
| K345 | Сияние свода · 3 | [spr_kt_canopy_3](art/fx/spr_kt_canopy_3.png) | 1808, 65 | 0, 0 | 779×71 | 1 | add | всегда | свет |
| K346 | Искры в кроне | [spr_kt_bloom](art/fx/spr_kt_bloom.png) | 1358, 79 | 0, 0 | 522×263 | 1 | add | всегда | свет |
