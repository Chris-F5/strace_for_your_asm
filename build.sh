#!/bin/bash

set -ex

nasm -f elf64 -o my.o my.asm
ld -o my my.o
