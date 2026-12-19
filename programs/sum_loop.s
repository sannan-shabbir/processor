# Sum 10 + 9 + ... + 1 with a bne loop, store it, then jump over one instruction.
        addi x5, x0, 10       # 0x00  i = 10
        addi x6, x0, 0        # 0x04  sum = 0
loop:   add  x6, x6, x5       # 0x08  sum += i
        addi x5, x5, -1       # 0x0c  i -= 1
        bne  x5, x0, loop     # 0x10  repeat while i != 0
        sw   x6, 0(x0)        # 0x14  mem[0] = sum (55)
        jal  x1, end          # 0x18  x1 = 0x1c, jump to 0x20
        addi x7, x0, 99       # 0x1c  skipped by the jump
end:    beq  x0, x0, end      # 0x20  stay here
