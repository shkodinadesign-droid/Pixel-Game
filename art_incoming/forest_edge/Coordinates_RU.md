# Предлесье · координаты для GameMaker

`rm_forest_entrance` · 1792 × 1088 px · сетка 32 px. Начало в левом верхнем углу комнаты, X вправо, Y вниз. Не округляй до клеток. [Карта](preview/Map.html) · [ТЗ](Claude_Forest_Edge_RU.md) · [Данные](placement.json).

**X, Y** задают origin (0, 0). **L, T** показывают левый верхний угол полного PNG на карте. Для отражения SX равен −1 и X = L + ширина. По Y всегда 1. Значение depth ставь со знаком из таблицы. При равной глубине сохраняй порядок E001–E137 из GML. Таблицы ниже сгруппированы по зонам.

## Каталог декора

| PNG | Предмет | Ширина × высота | На карте |
|---|---|---|---|
| [spr_feq_lamp](art/new/spr_feq_lamp.png) | Фонарь с плющом | 65 × 78 | 6 |
| [spr_feq_log](art/new/spr_feq_log.png) | Полое бревно | 91 × 48 | 6 |
| [spr_feq_daisy](art/new/spr_feq_daisy.png) | Ромашки | 29 × 24 | 28 |
| [spr_feq_violet](art/new/spr_feq_violet.png) | Наперстянки | 41 × 47 | 20 |
| [spr_feq_fern](art/new/spr_feq_fern.png) | Папоротник | 46 × 33 | 33 |
| [spr_feq_rocks](art/new/spr_feq_rocks.png) | Камни со мхом | 60 × 33 | 16 |
| [spr_feq_owl](art/new/spr_feq_owl.png) | Сова на пне | 61 × 60 | 2 |
| [spr_feq_rest](art/new/spr_feq_rest.png) | Навес для привала | 142 × 101 | 1 |
| [spr_feq_basket](art/new/spr_feq_basket.png) | Корзина грибника | 40 × 37 | 2 |
| [spr_feq_spring](art/new/spr_feq_spring.png) | Родник с кувшинками | 208 × 120 | 1 |
| [spr_feq_bench](art/new/spr_feq_bench.png) | Скамья с пледом | 86 × 41 | 1 |
| [spr_feq_wall](art/new/spr_feq_wall.png) | Каменная кладка | 91 × 49 | 6 |
| [spr_feq_ruin](art/new/spr_feq_ruin.png) | Лесные руины | 159 × 95 | 1 |
| [spr_feq_bell](art/new/spr_feq_bell.png) | Светящиеся колокольчики | 39 × 32 | 11 |
| [spr_feq_rune](art/new/spr_feq_rune.png) | Рунический камень | 66 × 68 | 2 |
| [spr_feq_arch](art/new/spr_feq_arch.png) | Арка из ветвей | 209 × 124 | 1 |

## Вход и привал · 34

| ID | Спрайт | X | Y | SX | L | T | depth |
|---|---|---|---|---|---|---|---|
| E069 | [spr_feq_fern](art/new/spr_feq_fern.png) | 320 | 551 | 1 | 320 | 551 | -575 |
| E070 | [spr_feq_fern](art/new/spr_feq_fern.png) | 232 | 553 | 1 | 232 | 553 | -585 |
| E071 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 122 | 579 | 1 | 122 | 579 | -611 |
| E073 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 366 | 599 | 1 | 366 | 599 | -622 |
| E075 | [spr_feq_fern](art/new/spr_feq_fern.png) | 85 | 667 | 1 | 85 | 667 | -671 |
| E076 | [spr_feq_violet](art/new/spr_feq_violet.png) | 343 | 627 | -1 | 302 | 627 | -673 |
| E077 | [spr_feq_log](art/new/spr_feq_log.png) | 218 | 643 | 1 | 218 | 643 | -690 |
| E083 | [spr_feq_owl](art/new/spr_feq_owl.png) | 334 | 674 | 1 | 334 | 674 | -733 |
| E084 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 158 | 725 | 1 | 158 | 725 | -735 |
| E087 | [spr_feq_lamp](art/new/spr_feq_lamp.png) | 11 | 695 | 1 | 11 | 695 | -767 |
| E088 | [spr_feq_violet](art/new/spr_feq_violet.png) | 332 | 728 | 1 | 332 | 728 | -767 |
| E089 | [spr_feq_fern](art/new/spr_feq_fern.png) | 385 | 748 | -1 | 339 | 748 | -767 |
| E090 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 360 | 756 | -1 | 300 | 756 | -767 |
| E092 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 376 | 756 | 1 | 376 | 756 | -779 |
| E096 | [spr_feq_violet](art/new/spr_feq_violet.png) | 643 | 797 | 1 | 643 | 797 | -843 |
| E097 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 550 | 815 | 1 | 550 | 815 | -847 |
| E098 | [spr_feq_fern](art/new/spr_feq_fern.png) | 553 | 844 | 1 | 553 | 844 | -876 |
| E111 | [spr_feq_lamp](art/new/spr_feq_lamp.png) | 455 | 845 | -1 | 390 | 845 | -922 |
| E112 | [spr_feq_log](art/new/spr_feq_log.png) | 282 | 908 | 1 | 282 | 908 | -955 |
| E113 | [spr_feq_lamp](art/new/spr_feq_lamp.png) | 189 | 880 | -1 | 124 | 880 | -957 |
| E116 | [spr_feq_violet](art/new/spr_feq_violet.png) | 171 | 925 | 1 | 171 | 925 | -971 |
| E117 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 157 | 950 | 1 | 157 | 950 | -973 |
| E118 | [spr_feq_fern](art/new/spr_feq_fern.png) | 523 | 941 | 1 | 523 | 941 | -973 |
| E121 | [spr_feq_rest](art/new/spr_feq_rest.png) | 563 | 881 | 1 | 563 | 881 | -981 |
| E122 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 683 | 960 | 1 | 683 | 960 | -983 |
| E123 | [spr_feq_basket](art/new/spr_feq_basket.png) | 564 | 954 | 1 | 564 | 954 | -990 |
| E124 | [spr_feq_violet](art/new/spr_feq_violet.png) | 690 | 961 | 1 | 690 | 961 | -994 |
| E126 | [spr_feq_violet](art/new/spr_feq_violet.png) | 285 | 952 | 1 | 285 | 952 | -998 |
| E127 | [spr_feq_fern](art/new/spr_feq_fern.png) | 36 | 969 | 1 | 36 | 969 | -1001 |
| E130 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 529 | 983 | 1 | 529 | 983 | -1006 |
| E134 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 590 | 1014 | 1 | 590 | 1014 | -1046 |
| E135 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 34 | 1024 | 1 | 34 | 1024 | -1056 |
| E136 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 49 | 1036 | -1 | 20 | 1036 | -1059 |
| E137 | [spr_feq_fern](art/new/spr_feq_fern.png) | 479 | 1054 | 1 | 479 | 1054 | -1086 |

## Родник и колодец · 28

| ID | Спрайт | X | Y | SX | L | T | depth |
|---|---|---|---|---|---|---|---|
| E004 | [spr_feq_log](art/new/spr_feq_log.png) | 450 | 60 | -1 | 359 | 60 | -94 |
| E005 | [spr_feq_owl](art/new/spr_feq_owl.png) | 713 | 50 | 1 | 713 | 50 | -109 |
| E011 | [spr_feq_fern](art/new/spr_feq_fern.png) | 143 | 122 | -1 | 97 | 122 | -154 |
| E014 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 451 | 192 | 1 | 451 | 192 | -215 |
| E017 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 394 | 210 | 1 | 394 | 210 | -242 |
| E018 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 720 | 218 | 1 | 720 | 218 | -250 |
| E025 | [spr_feq_fern](art/new/spr_feq_fern.png) | 476 | 263 | 1 | 476 | 263 | -295 |
| E027 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 296 | 282 | 1 | 296 | 282 | -305 |
| E031 | [spr_feq_violet](art/new/spr_feq_violet.png) | 469 | 285 | 1 | 469 | 285 | -331 |
| E032 | [spr_feq_violet](art/new/spr_feq_violet.png) | 374 | 292 | 1 | 374 | 292 | -338 |
| E034 | [spr_feq_violet](art/new/spr_feq_violet.png) | 32 | 298 | 1 | 32 | 298 | -344 |
| E036 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 488 | 327 | 1 | 488 | 327 | -350 |
| E039 | [spr_feq_fern](art/new/spr_feq_fern.png) | 721 | 330 | -1 | 675 | 330 | -362 |
| E041 | [spr_feq_violet](art/new/spr_feq_violet.png) | 128 | 329 | 1 | 128 | 329 | -375 |
| E042 | [spr_feq_spring](art/new/spr_feq_spring.png) | 491 | 258 | 1 | 491 | 258 | -377 |
| E043 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 661 | 356 | 1 | 661 | 356 | -379 |
| E044 | [spr_feq_basket](art/new/spr_feq_basket.png) | 554 | 349 | -1 | 514 | 349 | -385 |
| E046 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 125 | 376 | 1 | 125 | 376 | -399 |
| E048 | [spr_feq_fern](art/new/spr_feq_fern.png) | 676 | 375 | 1 | 676 | 375 | -407 |
| E050 | [spr_feq_fern](art/new/spr_feq_fern.png) | 71 | 385 | 1 | 71 | 385 | -417 |
| E051 | [spr_feq_violet](art/new/spr_feq_violet.png) | 462 | 374 | 1 | 462 | 374 | -420 |
| E052 | [spr_feq_bench](art/new/spr_feq_bench.png) | 569 | 384 | 1 | 569 | 384 | -424 |
| E054 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 399 | 412 | 1 | 399 | 412 | -435 |
| E055 | [spr_feq_fern](art/new/spr_feq_fern.png) | 197 | 406 | 1 | 197 | 406 | -438 |
| E058 | [spr_feq_wall](art/new/spr_feq_wall.png) | 345 | 412 | 1 | 345 | 412 | -460 |
| E059 | [spr_feq_wall](art/new/spr_feq_wall.png) | 646 | 417 | 1 | 646 | 417 | -465 |
| E062 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 722 | 455 | 1 | 722 | 455 | -478 |
| E063 | [spr_feq_fern](art/new/spr_feq_fern.png) | 701 | 453 | 1 | 701 | 453 | -485 |

## Развилка · 19

| ID | Спрайт | X | Y | SX | L | T | depth |
|---|---|---|---|---|---|---|---|
| E001 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 950 | 41 | 1 | 950 | 41 | -42 |
| E002 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1016 | 67 | 1 | 1016 | 67 | -90 |
| E003 | [spr_feq_fern](art/new/spr_feq_fern.png) | 794 | 61 | 1 | 794 | 61 | -93 |
| E006 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 794 | 90 | 1 | 794 | 90 | -113 |
| E007 | [spr_feq_log](art/new/spr_feq_log.png) | 878 | 79 | 1 | 878 | 79 | -126 |
| E010 | [spr_feq_wall](art/new/spr_feq_wall.png) | 977 | 95 | 1 | 977 | 95 | -143 |
| E015 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1037 | 187 | 1 | 1037 | 187 | -219 |
| E019 | [spr_feq_lamp](art/new/spr_feq_lamp.png) | 810 | 276 | -1 | 745 | 276 | -274 |
| E026 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 1123 | 270 | 1 | 1123 | 270 | -302 |
| E028 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1157 | 287 | 1 | 1157 | 287 | -319 |
| E033 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1117 | 317 | 1 | 1117 | 317 | -340 |
| E035 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1114 | 313 | 1 | 1114 | 313 | -345 |
| E037 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1173 | 322 | 1 | 1173 | 322 | -353 |
| E038 | [spr_feq_violet](art/new/spr_feq_violet.png) | 1011 | 312 | 1 | 1011 | 312 | -358 |
| E045 | [spr_feq_violet](art/new/spr_feq_violet.png) | 770 | 343 | 1 | 770 | 343 | -389 |
| E047 | [spr_feq_fern](art/new/spr_feq_fern.png) | 795 | 375 | -1 | 749 | 375 | -407 |
| E056 | [spr_feq_lamp](art/new/spr_feq_lamp.png) | 1030 | 374 | 1 | 1030 | 374 | -451 |
| E060 | [spr_feq_fern](art/new/spr_feq_fern.png) | 942 | 457 | 1 | 942 | 457 | -475 |
| E064 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1060 | 474 | 1 | 1060 | 474 | -497 |

## Поляна лягушонка · 21

| ID | Спрайт | X | Y | SX | L | T | depth |
|---|---|---|---|---|---|---|---|
| E008 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 1590 | 94 | 1 | 1590 | 94 | -126 |
| E009 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1316 | 106 | 1 | 1316 | 106 | -137 |
| E012 | [spr_feq_violet](art/new/spr_feq_violet.png) | 1334 | 118 | 1 | 1334 | 118 | -164 |
| E013 | [spr_feq_ruin](art/new/spr_feq_ruin.png) | 1444 | 176 | 1 | 1444 | 176 | -191 |
| E016 | [spr_feq_rune](art/new/spr_feq_rune.png) | 1597 | 201 | 1 | 1597 | 201 | -240 |
| E020 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1580 | 245 | 1 | 1580 | 245 | -276 |
| E021 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1642 | 256 | 1 | 1642 | 256 | -279 |
| E022 | [spr_feq_wall](art/new/spr_feq_wall.png) | 1375 | 262 | 1 | 1375 | 262 | -285 |
| E023 | [spr_feq_violet](art/new/spr_feq_violet.png) | 1376 | 250 | 1 | 1376 | 250 | -285 |
| E024 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1337 | 268 | 1 | 1337 | 268 | -285 |
| E029 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1404 | 294 | 1 | 1404 | 294 | -325 |
| E030 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1357 | 297 | 1 | 1357 | 297 | -329 |
| E040 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1454 | 336 | 1 | 1454 | 336 | -367 |
| E049 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1517 | 379 | 1 | 1517 | 379 | -411 |
| E053 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1497 | 403 | 1 | 1497 | 403 | -434 |
| E057 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1483 | 425 | 1 | 1483 | 425 | -456 |
| E061 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 1512 | 443 | 1 | 1512 | 443 | -475 |
| E065 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1513 | 507 | 1 | 1513 | 507 | -538 |
| E066 | [spr_feq_rune](art/new/spr_feq_rune.png) | 1539 | 487 | 1 | 1539 | 487 | -554 |
| E067 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1414 | 533 | 1 | 1414 | 533 | -556 |
| E068 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1422 | 532 | 1 | 1422 | 532 | -564 |

## Центральный сундук · 17

| ID | Спрайт | X | Y | SX | L | T | depth |
|---|---|---|---|---|---|---|---|
| E081 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 1101 | 692 | 1 | 1101 | 692 | -724 |
| E082 | [spr_feq_fern](art/new/spr_feq_fern.png) | 920 | 697 | 1 | 920 | 697 | -729 |
| E086 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 812 | 740 | 1 | 812 | 740 | -763 |
| E091 | [spr_feq_lamp](art/new/spr_feq_lamp.png) | 937 | 693 | -1 | 872 | 693 | -770 |
| E093 | [spr_feq_violet](art/new/spr_feq_violet.png) | 985 | 768 | 1 | 985 | 768 | -814 |
| E095 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1050 | 806 | 1 | 1050 | 806 | -838 |
| E099 | [spr_feq_log](art/new/spr_feq_log.png) | 687 | 844 | 1 | 687 | 844 | -891 |
| E100 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 746 | 872 | 1 | 746 | 872 | -895 |
| E103 | [spr_feq_fern](art/new/spr_feq_fern.png) | 803 | 873 | 1 | 803 | 873 | -905 |
| E106 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 959 | 891 | 1 | 959 | 891 | -914 |
| E110 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 890 | 889 | 1 | 890 | 889 | -921 |
| E114 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1126 | 935 | 1 | 1126 | 935 | -967 |
| E128 | [spr_feq_wall](art/new/spr_feq_wall.png) | 1074 | 954 | 1 | 1074 | 954 | -1002 |
| E129 | [spr_feq_violet](art/new/spr_feq_violet.png) | 1038 | 957 | 1 | 1038 | 957 | -1003 |
| E131 | [spr_feq_violet](art/new/spr_feq_violet.png) | 1163 | 981 | 1 | 1163 | 981 | -1027 |
| E132 | [spr_feq_fern](art/new/spr_feq_fern.png) | 803 | 996 | -1 | 757 | 996 | -1028 |
| E133 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 791 | 1010 | 1 | 791 | 1010 | -1042 |

## Южная арка · 18

| ID | Спрайт | X | Y | SX | L | T | depth |
|---|---|---|---|---|---|---|---|
| E072 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1428 | 580 | 1 | 1428 | 580 | -612 |
| E074 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 1692 | 603 | 1 | 1692 | 603 | -635 |
| E078 | [spr_feq_log](art/new/spr_feq_log.png) | 1603 | 650 | -1 | 1512 | 650 | -697 |
| E079 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1578 | 672 | 1 | 1578 | 672 | -701 |
| E080 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1503 | 685 | 1 | 1503 | 685 | -708 |
| E085 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1428 | 752 | 1 | 1428 | 752 | -753 |
| E094 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1703 | 800 | 1 | 1703 | 800 | -832 |
| E101 | [spr_feq_violet](art/new/spr_feq_violet.png) | 1193 | 858 | 1 | 1193 | 858 | -904 |
| E102 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1657 | 873 | 1 | 1657 | 873 | -904 |
| E104 | [spr_feq_arch](art/new/spr_feq_arch.png) | 1208 | 785 | 1 | 1208 | 785 | -908 |
| E105 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1411 | 889 | 1 | 1411 | 889 | -912 |
| E107 | [spr_feq_bell](art/new/spr_feq_bell.png) | 1593 | 885 | 1 | 1593 | 885 | -916 |
| E108 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1230 | 897 | 1 | 1230 | 897 | -920 |
| E109 | [spr_feq_fern](art/new/spr_feq_fern.png) | 1380 | 888 | 1 | 1380 | 888 | -920 |
| E115 | [spr_feq_wall](art/new/spr_feq_wall.png) | 1478 | 921 | -1 | 1387 | 921 | -969 |
| E119 | [spr_feq_violet](art/new/spr_feq_violet.png) | 1592 | 927 | 1 | 1592 | 927 | -973 |
| E120 | [spr_feq_daisy](art/new/spr_feq_daisy.png) | 1544 | 951 | 1 | 1544 | 951 | -974 |
| E125 | [spr_feq_rocks](art/new/spr_feq_rocks.png) | 1557 | 964 | 1 | 1557 | 964 | -996 |

## Существующий указатель

`inst_68478C39` · `obj_forest_sign` · (192, 864) · depth −925. Спрайт [spr_forest_sign](references/existing/spr_forest_sign.png) рисовать в масштабе 1×. Оставить масштаб экземпляра 0,5906516. Надпись центрировать в (252, 879).

## Слои комнаты

| PNG | Содержимое | X | Y | depth |
|---|---|---|---|---|
| [spr_feq_meadow](art/ground/spr_feq_meadow.png) | Земля, тропинки и мелкие детали | 0 | 0 | 390 |
| [spr_feq_shadow](art/ground/spr_feq_shadow.png) | Статичные тени | 0 | 0 | 380 |
| [spr_feq_sky](art/fx/spr_feq_sky.png) | Тени крон и прохлада у камня | 0 | 0 | -1500 |
| [spr_feq_sun](art/fx/spr_feq_sun.png) | Утренние лучи | 0 | 0 | -1501 |
| [spr_feq_mist](art/fx/spr_feq_mist.png) | Дымка у входа в чащу | 0 | 0 | -1502 |

## Локальный свет · 46 точек

Для отрисовки использовать X, Y. Цель задаёт центр сияния для сверки.

| ID | PNG | X | Y | Цель X, Y | depth |
|---|---|---|---|---|---|
| L001 | [spr_feq_glow_lamp](art/fx/spr_feq_glow_lamp.png) | 30 | 703 | 60, 733 | -1503 |
| L002 | [spr_feq_glow_lamp](art/fx/spr_feq_glow_lamp.png) | 110 | 888 | 140, 918 | -1504 |
| L003 | [spr_feq_glow_lamp](art/fx/spr_feq_glow_lamp.png) | 376 | 853 | 406, 883 | -1505 |
| L004 | [spr_feq_glow_lamp](art/fx/spr_feq_glow_lamp.png) | 1049 | 382 | 1079, 412 | -1506 |
| L005 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1399 | 286 | 1423, 310 | -1507 |
| L006 | [spr_feq_glow_rune](art/fx/spr_feq_glow_rune.png) | 1587 | 191 | 1630, 234 | -1508 |
| L007 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1575 | 237 | 1599, 261 | -1509 |
| L008 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1449 | 328 | 1473, 352 | -1510 |
| L009 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1311 | 98 | 1335, 122 | -1511 |
| L010 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1168 | 314 | 1192, 338 | -1512 |
| L011 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1492 | 395 | 1516, 419 | -1513 |
| L012 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1478 | 417 | 1502, 441 | -1514 |
| L013 | [spr_feq_glow_rune](art/fx/spr_feq_glow_rune.png) | 1529 | 477 | 1572, 520 | -1515 |
| L014 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1508 | 499 | 1532, 523 | -1516 |
| L015 | [spr_feq_glow_arch](art/fx/spr_feq_glow_arch.png) | 1218 | 804 | 1248, 834 | -1517 |
| L016 | [spr_feq_glow_arch](art/fx/spr_feq_glow_arch.png) | 1352 | 804 | 1382, 834 | -1518 |
| L017 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1652 | 865 | 1676, 889 | -1519 |
| L018 | [spr_feq_glow_lamp](art/fx/spr_feq_glow_lamp.png) | 858 | 701 | 888, 731 | -1520 |
| L019 | [spr_feq_glow_lamp](art/fx/spr_feq_glow_lamp.png) | 731 | 284 | 761, 314 | -1521 |
| L020 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1588 | 877 | 1612, 901 | -1522 |
| L021 | [spr_feq_glow_bell](art/fx/spr_feq_glow_bell.png) | 1332 | 260 | 1356, 284 | -1523 |
| L022 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 529 | 308 | 536, 315 | -1524 |
| L023 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 611 | 338 | 618, 345 | -1525 |
| L024 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 633 | 307 | 640, 314 | -1526 |
| L025 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 714 | 289 | 721, 296 | -1527 |
| L026 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 910 | 749 | 917, 756 | -1528 |
| L027 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 953 | 773 | 960, 780 | -1529 |
| L028 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 1284 | 816 | 1291, 823 | -1530 |
| L029 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 1331 | 848 | 1338, 855 | -1531 |
| L030 | [spr_feq_spark_mint](art/fx/spr_feq_spark_mint.png) | 1429 | 328 | 1436, 335 | -1532 |
| L031 | [spr_feq_spark_mint](art/fx/spr_feq_spark_mint.png) | 1506 | 241 | 1513, 248 | -1533 |
| L032 | [spr_feq_spark_mint_big](art/fx/spr_feq_spark_mint_big.png) | 1580 | 200 | 1592, 212 | -1534 |
| L033 | [spr_feq_spark_mint_big](art/fx/spr_feq_spark_mint_big.png) | 1600 | 348 | 1612, 360 | -1535 |
| L034 | [spr_feq_spark_mint](art/fx/spr_feq_spark_mint.png) | 1488 | 389 | 1495, 396 | -1536 |
| L035 | [spr_feq_spark_mint](art/fx/spr_feq_spark_mint.png) | 1383 | 304 | 1390, 311 | -1537 |
| L036 | [spr_feq_spark_mint](art/fx/spr_feq_spark_mint.png) | 1569 | 468 | 1576, 475 | -1538 |
| L037 | [spr_feq_spark_gold_big](art/fx/spr_feq_spark_gold_big.png) | 999 | 468 | 1011, 480 | -1539 |
| L038 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 1366 | 202 | 1373, 209 | -1540 |
| L039 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 1174 | 341 | 1181, 348 | -1541 |
| L040 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 1241 | 199 | 1248, 206 | -1542 |
| L041 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 817 | 415 | 824, 422 | -1543 |
| L042 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 356 | 377 | 363, 384 | -1544 |
| L043 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 444 | 236 | 451, 243 | -1545 |
| L044 | [spr_feq_spark_mint](art/fx/spr_feq_spark_mint.png) | 1562 | 970 | 1569, 977 | -1546 |
| L045 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 358 | 770 | 365, 777 | -1547 |
| L046 | [spr_feq_spark_gold](art/fx/spr_feq_spark_gold.png) | 610 | 832 | 617, 839 | -1548 |

## Тени у объектов · 23 кадра

[Общая полоса](art/fx/spr_feq_contact_strip23.png) режется по 40 × 12 px слева направо. Ресурс `spr_feq_contact`, origin (0, 0), depth контроллера 370. Здесь номер кадра привязан к точке. Если объект отсутствует, скрыт или ушёл, этот кадр не выводится. В первой колонке даны отдельные файлы для сверки.

| Кадр | Объект | Исходные X, Y | Тень X, Y | Экземпляр |
|---|---|---|---|---|
| [0](references/extras/contact_000.png) | obj_forest_strawberry | 736, 160 | 717, 153 | `inst_FOREST_PLANT_01` |
| [1](references/extras/contact_001.png) | obj_forest_strawberry | 352, 192 | 333, 185 | `inst_FOREST_PLANT_02` |
| [2](references/extras/contact_002.png) | obj_forest_mushroom_brown | 320, 224 | 301, 217 | `inst_FOREST_PLANT_05` |
| [3](references/extras/contact_003.png) | obj_forest_berry_bush | 384, 224 | 365, 217 | `inst_434D16A7` |
| [4](references/extras/contact_004.png) | obj_forest_strawberry | 288, 256 | 269, 249 | `inst_FOREST_PLANT_04` |
| [5](references/extras/contact_005.png) | obj_forest_mushroom_white | 224, 256 | 204, 249 | `inst_27F75E8F` |
| [6](references/extras/contact_006.png) | obj_forest_strawberry | 352, 288 | 333, 281 | `inst_FOREST_PLANT_00` |
| [7](references/extras/contact_007.png) | obj_forest_mushroom_brown | 416, 288 | 397, 281 | `inst_2FFE8573` |
| [8](references/extras/contact_008.png) | obj_forest_mushroom_white | 160, 320 | 140, 313 | `inst_2F136B31` |
| [9](references/extras/contact_009.png) | obj_forest_frog | 1572, 300 | 1568, 324 | `inst_62F6B3D6` |
| [10](references/extras/contact_010.png) | obj_forest_strawberry | 96, 384 | 77, 377 | `inst_FOREST_PLANT_03` |
| [11](references/extras/contact_011.png) | obj_forest_chanterelle | 288, 384 | 268, 377 | `inst_74752203` |
| [12](references/extras/contact_012.png) | obj_forest_mushroom_white | 448, 416 | 428, 409 | `inst_FOREST_PLANT_06` |
| [13](references/extras/contact_013.png) | obj_forest_hedgehog | 736, 512 | 716, 505 | `inst_3E6DCBAE` |
| [14](references/extras/contact_014.png) | obj_forest_hedgehog | 304, 612 | 284, 605 | `inst_FOREST_HEDGEHOG` |
| [15](references/extras/contact_015.png) | obj_forest_mushroom_white | 1568, 800 | 1548, 793 | `inst_64E89B01` |
| [16](references/extras/contact_016.png) | obj_forest_chanterelle | 1600, 832 | 1580, 825 | `inst_23ED51DF` |
| [17](references/extras/contact_017.png) | obj_forest_mushroom_brown | 1536, 864 | 1517, 857 | `inst_7E2A3417` |
| [18](references/extras/contact_018.png) | obj_forest_moss | 651, 872.5 | 632, 866 | `inst_FOREST_PLANT_08` |
| [19](references/extras/contact_019.png) | obj_forest_chanterelle | 1499, 954 | 1479, 947 | `inst_FOREST_PLANT_12` |
| [20](references/extras/contact_020.png) | obj_forest_moss | 315, 981 | 296, 974 | `inst_FOREST_PLANT_16` |
| [21](references/extras/contact_021.png) | obj_forest_berry_bush | 474, 1050 | 455, 1043 | `inst_FOREST_PLANT_15` |
| [22](references/extras/contact_022.png) | obj_forest_moss | 420, 1052 | 401, 1045 | `inst_FOREST_PLANT_17` |

## Фрагменты тропы · для редактирования

Участки по 48 × 22 px уже учтены в земле. Отдельно не расставлять.

| Файл | L | T |
|---|---|---|
| [road_001.png](references/extras/road_001.png) | 698 | 590 |
| [road_002.png](references/extras/road_002.png) | 857 | 391 |
| [road_003.png](references/extras/road_003.png) | 854 | 344 |
| [road_004.png](references/extras/road_004.png) | 658 | 610 |
| [road_005.png](references/extras/road_005.png) | 1128 | 529 |
| [road_006.png](references/extras/road_006.png) | 1422 | 431 |
| [road_007.png](references/extras/road_007.png) | 1287 | 672 |
| [road_008.png](references/extras/road_008.png) | 1274 | 697 |
| [road_009.png](references/extras/road_009.png) | 1298 | 963 |
| [road_010.png](references/extras/road_010.png) | 572 | 724 |
| [road_011.png](references/extras/road_011.png) | 519 | 763 |
| [road_012.png](references/extras/road_012.png) | 1168 | 468 |
| [road_013.png](references/extras/road_013.png) | 244 | 803 |
| [road_014.png](references/extras/road_014.png) | 379 | 845 |
| [road_015.png](references/extras/road_015.png) | 1276 | 434 |
| [road_016.png](references/extras/road_016.png) | 1351 | 547 |

## Тестовые основания · выключены

Для проверки коллизий после приёмки. Все значения в пикселях. Переключатель `_use_walls` по умолчанию равен `false`. Опоры E104 разделены, середина арки свободна.

| ID | X | Y | Ширина | Высота |
|---|---|---|---|---|
| E004 | 368 | 94 | 73 | 9 |
| E005 | 726 | 99 | 34 | 8 |
| E007 | 887 | 113 | 73 | 9 |
| E010 | 984 | 131 | 76 | 9 |
| E013 | 1466 | 256 | 110 | 10 |
| E016 | 1612 | 253 | 35 | 12 |
| E019 | 784 | 344 | 17 | 7 |
| E022 | 1382 | 298 | 76 | 9 |
| E042 | 504 | 325 | 182 | 30 |
| E042 | 531 | 306 | 128 | 18 |
| E042 | 524 | 355 | 142 | 11 |
| E052 | 578 | 415 | 67 | 7 |
| E056 | 1039 | 442 | 17 | 7 |
| E058 | 352 | 448 | 76 | 9 |
| E059 | 653 | 453 | 76 | 9 |
| E066 | 1554 | 539 | 35 | 12 |
| E077 | 227 | 677 | 73 | 9 |
| E078 | 1521 | 684 | 73 | 9 |
| E083 | 347 | 723 | 34 | 8 |
| E087 | 20 | 763 | 17 | 7 |
| E091 | 911 | 761 | 17 | 7 |
| E099 | 696 | 878 | 73 | 9 |
| E104 | 1220 | 897 | 27 | 9 |
| E104 | 1379 | 897 | 26 | 9 |
| E111 | 429 | 913 | 17 | 7 |
| E112 | 291 | 942 | 73 | 9 |
| E113 | 163 | 948 | 17 | 7 |
| E115 | 1394 | 957 | 76 | 9 |
| E121 | 573 | 967 | 122 | 9 |
| E128 | 1081 | 990 | 76 | 9 |

