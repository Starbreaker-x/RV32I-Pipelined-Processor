#initializing register x1
lui x1, 0xFFFFF
ori x1, x1, 0xFFF

#sb
sb x1, 0(x0)
#sh
sh x1, 4(x0)
#sw
sw x1, 8(x0)