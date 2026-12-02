addi x1, x0, 10
addi x2, x0, 20
add x3, x1, x2
sw x3, 0(x0)
lw x4, 0(x0)
sub x5, x4, x1
beq x5, x4, 8
addi x6, x0, 100
slli x7, x3, 4
