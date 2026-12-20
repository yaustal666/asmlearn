.section .data

.globl PERSON_RECORD_SIZE
.equ PERSON_RECORD_SIZE, 32

.globl WEIGHT_OFFSET, HAIR_OFFSET, HEIGHT_OFFSET, AGE_OFFSET
.equ WEIGHT_OFFSET, 0
.equ HAIR_OFFSET, 8
.equ HEIGHT_OFFSET, 16
.equ AGE_OFFSET, 24

.globl people, numpeople

numpeople:
    .quad   (endpeople - people) / 32

people:
    .quad 280, 2, 72, 44
    .quad 250, 2, 62, 41
    .quad 180, 5, 12, 81
    .quad 256, 1, 34, 51
    .quad 300, 17, 100, 56
endpeople:
