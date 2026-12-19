# Original 2024 test program
        addi x4, x0, 10
        addi x5, x0, 20
        add  x6, x5, x4
        sw   x6, 0(x0)
        lw   x7, 0(x0)
        sub  x8, x7, x4
        sw   x0, 20(x0)
