# Learn How to Make Corewar Champions (PANDA Method)

The goal of this repository is to learn how to make a Corewar champion jump to a precise address.

> [!NOTE]
> Requires **Linux x86-64** (and `libncursesw` for the `-gui` mode).
> Each `corewar-panda-N` binary is a **modified Corewar VM**: it checks a custom victory condition at every cycle and prints `The player 1 (...) has won.`, `Victory condition not reached` or `Victory condition failed`.

Part of [corewar-learning](https://github.com/VivicatcHub/corewar-learning).

## How to Use

Build your champion with the provided Epitech assembler:

```bash
./asm my_champion.s     # creates my_champion.cor
```

Run it against a level:

```bash
./corewar-panda-1 my_champion.cor
```

If you want to see it visually:

```bash
./corewar-panda-1 my_champion.cor -gui
```

Or test every `.cor` of the folder against every level with `tester.sh`:

```bash
./tester.sh  # all levels
./tester.sh corewar-panda-2  # a single level
```

## How to Win

> [!WARNING]
> Stopping on the address right before or right after the target (499/501, 999/1001) makes you lose immediately: **jump** onto the target, don't walk to it.

### 1.

Make your process land exactly on address `500`.

### 2.

Make your process land exactly on address `1000`. `zjmp` can only move ±511 bytes (`IDX_MOD`), so you will need more than one jump.

### 3.

Fork exactly once (2 processes): the parent must stay within the first 40 bytes of memory while the child lands exactly on address `500`.
