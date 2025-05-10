
.macro LEAF_ENTRY Name, Section
        .global \Name
        .hidden \Name
        .type \Name, %function
\Name:
        .cfi_startproc
.endm

.macro LEAF_END Name, Section
        .size \Name, .-\Name
        .cfi_endproc
.endm

LEAF_ENTRY RhpAssignRefRiscV64, _TEXT
        sd    t4, 0(t3)
        addi  t3, t3, 8
        ret
LEAF_END RhpAssignRefRiscV64, _TEXT
