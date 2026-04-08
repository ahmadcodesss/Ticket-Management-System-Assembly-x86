# Ticket Management System

A console-based Ticket Management System built in x86 Assembly language. 
The system allows users to add, view, and delete tickets through a 
menu-driven interface, demonstrating low-level programming and direct 
hardware interaction using DOS interrupts.

## Features

- Add new tickets (up to 5)
- View all saved tickets
- Delete a ticket by number
- Menu-driven console interface

## Concepts Applied

- **DOS Interrupts** — Uses INT 21h for input/output and program control
- **Memory Segmentation** — Data and code organized into separate segments using `.data` and `.code`
- **Array Management** — Tickets stored in a fixed-size byte array with manual index calculation
- **String Handling** — Manual character-by-character input with `$`-terminated strings
- **Shift Logic** — On deletion, remaining tickets are manually shifted in memory to fill the gap
- **Registers** — Direct use of AX, BX, CX, DX, SI, DI registers for arithmetic and memory addressing

## Tech Stack

- Language: x86 Assembly (MASM)
- Platform: DOS / DOSBox

## Project Structure

- `main.asm` — Contains all code including data definitions, main loop, and procedures 
for adding, viewing, and deleting tickets
