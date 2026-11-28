// Capstone Project - Part C
// K = 83
// Start row: K = 83 -> SCREEN (16384) + 32 * 83 = 19040
// Height: 20 rows (rows 83 to 102)
// Width: 16 * ((83 mod 4) + 1) = 16 * (3 + 1) = 64 pixels (4 words from left edge)

(LOOP)
    @KBD
    D=M
    @DRAW
    D;JNE               // Any key pressed -> draw black (-1)

    @color
    M=0                 // No key pressed -> clear white (0)
    @START_BOX
    0;JMP

(DRAW)
    @color
    M=-1

(START_BOX)
    @19040              // Row 83, word 0: 16384 + 32 * 83 = 19040
    D=A
    @addr
    M=D

    @20                 // Height = 20 rows
    D=A
    @count
    M=D

(ROW_LOOP)
    // Word 0: addr + 0 (pixels 0..15)
    @addr
    A=M
    @color
    D=M
    @addr
    A=M
    M=D

    // Word 1: addr + 1 (pixels 16..31)
    @addr
    D=M+1
    @cur
    M=D
    @color
    D=M
    @cur
    A=M
    M=D

    // Word 2: addr + 2 (pixels 32..47)
    @addr
    D=M+1
    D=D+1
    @cur
    M=D
    @color
    D=M
    @cur
    A=M
    M=D

    // Word 3: addr + 3 (pixels 48..63)
    @addr
    D=M
    @3
    D=D+A
    @cur
    M=D
    @color
    D=M
    @cur
    A=M
    M=D

    // Move to next row: addr = addr + 32
    @addr
    D=M
    @32
    D=D+A
    @addr
    M=D

    // Decrement row counter
    @count
    MD=M-1
    @ROW_LOOP
    D;JGT

    @LOOP
    0;JMP