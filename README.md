# Register and Memory Operations Analyzer

## 1. Project Overview

This project demonstrates the organization and functionality of x86-64 processor registers, memory addressing modes, processor flags, and bitwise operations.

The main purpose of the Register and Memory Operations Analyzer is to understand how assembly language instructions interact with processor registers and memory.

The program was written in NASM x86-64 assembly language and tested using SASM.

## 2. Register Organization

### General-Purpose Registers

The program uses the following general-purpose registers:

- RAX – accumulator register.
- RBX – base register.
- RCX – counter register.
- RDX – data register.

These registers can store data and perform arithmetic and logical operations.

### Register Sizes and Relationships

The x86-64 architecture supports different register sizes:

- 64-bit: RAX
- 32-bit: EAX
- 16-bit: AX
- 8-bit: AH and AL

The program demonstrates how modifying smaller registers affects RAX.

Initial value:

`0x123456789ABCDEF0`

After modifying AL:

`0x123456789ABCDE55`

After modifying AX:

`0x123456789ABC1122`

After modifying EAX:

`0x00000000AABBCCDD`

Writing to EAX clears the upper 32 bits of RAX in x86-64 architecture.

### Special-Purpose Registers

- RIP – stores the address of the next instruction.
- RFLAGS – contains processor status and control flags.
- RSP – points to the top of the stack.
- RBP – commonly serves as a base pointer for stack frames.
- CS – Code Segment register.
- DS – Data Segment register.
- SS – Stack Segment register.
- ES – Extra Segment register.

RIP, RSP, and RFLAGS were examined using the SASM debugger. Segment registers were studied conceptually.

## 3. Addressing Modes

The program demonstrates different addressing modes.

### Register Addressing

Example:

`mov rax, rbx`

The value from RBX is copied into RAX.

### Immediate Addressing

Example:

`mov rcx, 100`

A constant value is loaded directly into RCX.

### Direct Memory Addressing

The first array element is accessed directly using its memory label.

Result: 10.

### Register Indirect Addressing

The address of the array is loaded into RBX using LEA. The first element is accessed through `[rbx]`.

Result: 10.

### Based-Indexed Addressing

A base register and an index register are used to access an array element.

Result: 30.

### Displacement Addressing

A displacement of 8 bytes is added to the base address to access the second element.

Result: 20.

### Indexed Addressing

The index register and scale factor are used to access the fifth element.

Result: 50.

Each array element occupies 8 bytes. The effective address is calculated using:

`Base + Index × Scale + Displacement`

The retrieved values are stored in separate memory variables.

## 4. Processor Flags

The program investigates four processor flags.

- ZF (Zero Flag): Set when the result is zero.
- CF (Carry Flag): Indicates an unsigned carry or borrow.
- SF (Sign Flag): Reflects the most significant bit of the result.
- OF (Overflow Flag): Indicates signed arithmetic overflow.

### Flag Experiments

**Experiment 1: Zero Flag**

Operation: 25 − 25

Result: 0

ZF = 1, CF = 0, SF = 0, OF = 0.

The Zero Flag becomes 1 because the result is zero.

**Experiment 2: Carry Flag and Sign Flag**

Operation: 3 − 5 (16-bit)

Result: 0xFFFE

ZF = 0, CF = 1, SF = 1, OF = 0.

The Carry Flag is set because unsigned subtraction requires a borrow. The Sign Flag is set because the most significant bit is 1.

**Experiment 3: Overflow Flag**

Operation: 127 + 1 (8-bit)

Result: 0x80

ZF = 0, CF = 0, SF = 1, OF = 1.

Signed overflow occurs because the maximum positive signed 8-bit value exceeds its representable range after adding 1.

Unsigned carry and signed overflow represent different conditions.

The flags were examined using the SASM debugger.

## 5. Bitwise Operations

The program implements four bitwise operations using 8-bit registers.

Initial operands:

- Operand A: `0x3C` = `00111100`
- Operand B: `0x0F` = `00001111`

### AND

Result: `0x0C` = `00001100`

AND sets a bit to 1 only when both corresponding bits are 1.

### OR

Result: `0x3F` = `00111111`

OR sets a bit to 1 when at least one corresponding bit is 1.

### XOR

Result: `0x33` = `00110011`

XOR sets a bit to 1 when the corresponding bits are different.

### NOT

Result: `0xC3` = `11000011`

NOT inverts every bit of the operand. It does not modify processor flags.

All calculated results are stored in memory variables.

## 6. Instructions to Compile and Run

### Requirements

- NASM x86-64 assembly language.
- SASM development environment.
- A compatible x86-64 execution environment.

### Running the Program

1. Open SASM.
2. Open `register_analyzer.asm` from the `src` directory.
3. Select the appropriate x86-64 configuration.
4. Build the program.
5. Run the program.
6. Use the debugger and breakpoints to inspect registers, memory values, and processor flags.

Source file: `src/register_analyzer.asm`

## 7. Reflection

During this assignment, I learned how general-purpose registers work and how different register sizes are related. I also learned that writing to a 32-bit register in x86-64 clears the upper 32 bits of its corresponding 64-bit register. The assignment helped me understand how special-purpose registers control program execution and processor state.

I also learned how addressing modes provide different ways to access memory and how processor flags describe arithmetic results. Bitwise operations showed me how individual bits can be manipulated using simple assembly instructions. One of the main challenges was understanding register relationships and verifying the results using the SASM debugger. Overall, this assignment improved my understanding of low-level programming and computer architecture.

## 8. Screenshots

The screenshots demonstrating register operations, special-purpose registers, addressing modes, processor flags, and bitwise operations are available in the `docs/screenshots/` directory.