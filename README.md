# CSE233 – Assignment 2: Basic Forks and C Style Development

Operating Systems (CSE233) – Alamein International University

## Description

This repository contains the code examples from **Lab 5 (Process Management)**, a Makefile that builds and runs them, and written answers explaining each example plus the jobs of the **linker** and the **loader**.

| File | What it shows |
|------|---------------|
| `process_creation.c` | Creating a child process with `fork()`; parent and child each print their PID |
| `file1.c` + `file2.c` | **Linker**: `hello()` is defined in `file1.c` and called from `file2.c`; the linker joins them into one executable |
| `simple_program.c` | **Loader**: a simple program whose shared-library dependencies are shown with `ldd` |
| `Makefile` | Builds all programs, runs them, and cleans the build |
| `answers.txt` | Written answers and explanations for every exercise |
| `screenshots/` | Screenshots of compiling and running the code |

Exercises 2–4 (background jobs, `kill`, `SIGSTOP` / `SIGCONT`) are shell commands, so they are explained in `answers.txt` and shown in the screenshots rather than written as C files.

## Requirements

- Linux (tested on Ubuntu in a VMware virtual machine)
- GCC and Make:

```bash
sudo apt install gcc make
```

## Installation

```bash
git clone https://github.com/haidy337/OpS-Assignment2.git
cd OpS-Assignment2
make
```

## Usage

| Command | What it does |
|---------|--------------|
| `make` | Compiles `process_creation`, `output_program` and `simple_program` |
| `make run` | Builds everything, runs the three programs, then runs `ldd simple_program` |
| `make clean` | Deletes the compiled executables |

Example output of `make run`:

```text
./process_creation
This is the parent process. PID: 8242
This is the child process. PID: 8243
./output_program
Hello from file1 (modified)!
./simple_program
This is a simple program.
ldd simple_program
        linux-vdso.so.1 (0x000075ad19723000)
        libc.so.6 => /usr/lib/x86_64-linux-gnu/libc.so.6 (0x000075ad19400000)
        /lib64/ld-linux-x86-64.so.2 (0x000075ad19725000)
```

PIDs, the parent/child print order and `ldd` addresses will differ on every run and machine.

### Process control commands (Exercises 2–4)

```bash
sleep 300 &            # start a process in the background
jobs                   # list background jobs
ps aux | grep sleep    # find the PID of sleep
kill <PID>             # terminate it (SIGTERM)
kill -STOP <PID>       # pause it
kill -CONT <PID>       # resume it
```

## Linker vs. Loader (summary)

- **Linker** – runs at build time. Combines object files and libraries into one executable and resolves references between them (e.g. the call to `hello()` in `file2.c` → its definition in `file1.c`).
- **Loader** – runs when the program starts. Loads the executable into memory, and for dynamically linked programs loads the shared libraries it needs (shown by `ldd`) before execution begins.

Full explanations are in `answers.txt`.

## Authors

Haidy Hany Moftah – 24100463

## License

This project is licensed under the [MIT License](LICENSE).

## Project Status

Complete – submitted for CSE233 Assignment 2.
