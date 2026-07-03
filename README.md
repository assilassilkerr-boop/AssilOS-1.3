# AssilOS 1.3

AssilOS 1.3 is a lightweight, independent 16-bit real-mode operating system built on top of the Femto OS core architecture. It features a custom command-line interface, a modular 32-byte directory entry filesystem structure, and low-level system call interrupts for software execution.

## System Architecture Layout

| Sector | Size | Allocation Content |
| :--- | :--- | :--- |
| **0** | 1 Sector | Master Boot Record (MBR) / Bootloader |
| **1 - 3** | 3 Sectors | Root Directory Table Index (`/`) |
| **4** | 1 Sector | File Allocation Free Chain Table |
| **5 - 12** | 8 Sectors | Core OS Kernel Binary (`assilos`) |
| **14** | 1 Sector | User Application Space (`welcome`) |
| **15** | 1 Sector | Utility Block (`clear`) |
| **16** | 3 Sectors | Help & Documentation Block (`help`) |

## Requirements & Toolchain

To compile and build the operating system image, you must have the following tools available in your path:

*   **Host Environment:** Terminal (Linux distros or FreeBSD/OpenBSD/NetBSD or MacOS/MacOS X)  MSYS2 (Tested with 2022-10-28 package tree on Windows 7)
*   **Assembler:** NASM (Netwide Assembler)
*   **Core Utilities:** GNU `dd` (with support for `seek` and `skip` operands)
*   **Emulator/Virtualization:** VirtualBox or QEMU (for runtime emulation)

## Build Instructions

1. Open your MSYS2 terminal or linux/BSD/MacOS terminal and navigate to the project directory:
   ```bash
   cd /c/AssilOS13