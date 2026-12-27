#initializing register x1
lui x1, 0xFFFFF
ori x1, x1, 0xFFF
sw x1, 0(x0)

#lb
lb x2, 0(x0)
#lh
lh x3, 0(x0)
#lw
lw x4, 0(x0)
#lbu
lbu x5, 0(x0)
#lhu
lhu x6, 0(x0)
