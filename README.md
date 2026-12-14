# Logic Programming Labs

Репозиторий с лабораторными работами по логическому программированию (Prolog и Logtalk).

## Содержание

- [Лабораторная работа №1. Основы логического программирования (Prolog)](lab_1/README.md)
- [Лабораторная работа №2. Рекурсия и списки в Prolog](lab_2/README.md)
- [Лабораторная работа №3. Объектно-ориентированное логическое программирование (Logtalk)](lab_3/README.md)

## Структура репозитория

```text
logic-programming/
├── lab_1/
│   ├── README.md
│   ├── src/
│   │   ├── task1.pl
│   │   ├── task2.pl
│   │   └── task3.pl
│   └── img/
│       ├── output_task_1.png
│       ├── output_task_2.png
│       └── output_task_3.png
├── lab_2/
│   ├── README.md
│   ├── src/
│   │   ├── task1.pl
│   │   ├── task9.pl
│   │   └── task15.pl
│   └── img/
│       ├── output_task_1.png
│       ├── output_task_9.png
│       └── output_task_15.png
├── lab_3/
│   ├── README.md
│   ├── src/
│   │   ├── Set1.lgt
│   │   ├── Set1Tests.lgt
│   │   └── Set1TestsLoader.lgt
│   └── img/
│       ├── output_1.png
│       ├── output_2.png
│       ├── output_3.png
│       └── output_4.png
└── README.md
```

## Инструменты

- **SWI-Prolog** — среда выполнения Prolog
- **Logtalk** — объектно-ориентированное расширение для Prolog

## Как запускать

### Лабораторная работа №1 и №2 (Prolog)

```bash
swipl
?- [task1].
```

### Лабораторная работа №3 (Logtalk)

```bash
swilgt -l Set1TestsLoader.lgt -g halt
```

или для интерактивного режима:

```bash
swilgt -l Set1TestsLoader.lgt
```

---
