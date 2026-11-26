# SystemVerilog

## Overview
This repository contains SystemVerilog practice programs covering fundamental language concepts, RTL design, testbench development, data structures, object-oriented programming, randomization, constraints, and verification-oriented exercises.

The programs are organized into individual folders, with design and testbench files maintained separately wherever applicable.

## Topics Covered

### 1. SystemVerilog Fundamentals
- Test default values
- `typedef` implementation
- `enum` implementation
- Enumeration methods
- Static casting
- Dynamic casting
- Named argument passing
- Default argument values
- Argument binding by name
- `void` functions
- Return in tasks and functions

### 2. Arrays and Array Operations
- Dynamic arrays
- Associative arrays
- Associative array methods
- Queue operations without built-in methods
- Multidimensional arrays
- Packed and unpacked multidimensional arrays
- Array querying functions
- Array assignment using tasks
- Array sum using functions
- Array copy and comparison
- Array reference arguments
- Dynamic array allocation, resizing, and memory allocation
- Array maximum and minimum operations
- Array reversal with and without built-in methods
- Randomized array values
- Duplicate element detection
- Unique random values
- Array manipulation using tasks and functions

### 3. Tasks, Functions and Argument Passing
- Arithmetic operations using tasks
- Right shift using functions
- Pass by value
- Pass by reference
- Pass by reference with `const`
- Named argument passing
- Default arguments
- Recursive functions
- Array operations using tasks and functions
- Swap variables without a third variable

### 4. Structures and User-Defined Types
- `typedef` using structures
- Enumeration using structures
- Functions using structures
- Tasks using structures

### 5. Object-Oriented Programming (OOP)
- Class and object
- Class display and deallocation
- Classes with default values
- Classes with user-defined values
- Forward declaration
- Inheritance
- Local access specifier
- Protected access specifier
- `this` keyword
- Base class method overriding
- `super` keyword
- Polymorphism
- Shallow copy and deep copy

### 6. Randomization
- Generate cyclic values
- Generate random data values
- Generate random address values
- `$urandom`
- `$urandom` with seed
- `$urandom_range`
- `$srandom`
- Unique random value generation
- Randomized arrays

### 7. Constraints
- Generate unique random values
- Generate ascending arrays
- Generate 32-bit variables containing eight 1s
- Address generation constraints
- Duplicate element exercises
- Array reversal without built-in methods

### 8. RTL Design and Testbench Exercises
- Full Adder using interface
- Half Adder using interface
- Half Adder with DUT and testbench
- D Flip-Flop using a task in interface
- T Flip-Flop
- 4:1 MUX using 2:1 MUX
- 4-input NAND using 2-input NAND gates
- 4-bit left shift register without `<<`
- 4-bit right shift register without `>>`
- FIFO testbench

### 9. Mailbox
- Generate address and data using mailbox
- Half Adder using mailbox
- Full Adder using mailbox
- Half Adder with full architecture
- Full Adder with full architecture
- D Flip-Flop using mailbox
- Mailbox producer-consumer
- Mailbox transaction transfer

### 10. Semaphore and Synchronization
- Semaphore
- Semaphore counter
- Mailbox synchronization exercises

### 11. Concurrency and Process Control
- `fork...join`
- `fork...join_any`
- `fork...join_none`
- `wait fork`
- `disable fork`
- Process exercises

## Repository Structure

Each program is maintained in its own directory for easy navigation.

    SystemVerilog/
    ├── README.md
    ├── Test Default values/
    │   ├── design.sv
    │   └── testbench.sv
    ├── Implementation of typedef/
    │   ├── design.sv
    │   └── testbench.sv
    ├── Implementation of enum/
    │   ├── design.sv
    │   └── testbench.sv
    └── ...

## Tools
- HDL: SystemVerilog
- Simulation: HDL simulators
- Version Control: Git and GitHub

## Purpose
The purpose of this repository is to strengthen SystemVerilog fundamentals, practice RTL design and testbench development, and build a reference collection of examples relevant to digital design and functional verification.

## Author
**Dhanush Vasudevaraju**

GitHub: [Dhanush2612](https://github.com/Dhanush2612)
