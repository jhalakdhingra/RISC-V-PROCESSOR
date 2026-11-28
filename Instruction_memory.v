module instruction_memory(
    input clk,
    input reset,
    input [31:0] read_address,
    output reg [31:0] instruction_out
);

    reg [31:0] I_Mem [0:63];
    integer k;

    // Initialize instruction memory
    initial begin

        for (k = 0; k < 64; k = k + 1)
            I_Mem[k] = 32'b0;

// R-TYPE INSTRUCTIONS: ADD, SUB, AND, OR

I_Mem[0]  = 32'h003100B3; // ADD x1, x2, x3
I_Mem[1]  = 32'h40628233; // SUB x4, x5, x6
I_Mem[2]  = 32'h009474B3; // AND x9, x8, x9
I_Mem[3]  = 32'h00C5E533; // OR  x10, x11, x12
I_Mem[4]  = 32'h00F706B3; // ADD x13, x14, x15
I_Mem[5]  = 32'h41288833; // SUB x16, x17, x18
I_Mem[6]  = 32'h015A79B3; // AND x19, x20, x21
I_Mem[7]  = 32'h018BEB33; // OR  x22, x23, x24
I_Mem[8]  = 32'h01BD0CB3; // ADD x25, x26, x27
I_Mem[9]  = 32'h41EE8E33; // SUB x28, x29, x30
I_Mem[10] = 32'h0020FFB3; // AND x31, x1, x2
I_Mem[11] = 32'h005261B3; // OR  x3, x4, x5
// B-TYPE INSTRUCTIONS: BEQ

I_Mem[12] = 32'h418A0A33; // SUB x20,x20,x24   (loop body: counter -= 19)
I_Mem[13] = 32'h000A0463; // BEQ x20,x0,+8     (exit when counter == 0 -> I_Mem[15])
I_Mem[14] = 32'hFE000CE3; // BEQ x0,x0,-8      (backward branch to I_Mem[12])
I_Mem[15] = 32'h00208463; // BEQ x1,x2,+8      (46 vs 6, not taken)
I_Mem[16] = 32'h00628463; // BEQ x5,x6,+8      (35 == 35, taken, skips I_Mem[17])
I_Mem[17] = 32'h01FF8FB3; // ADD x31,x31,x31   (must be skipped)

//I_Mem[12] = 32'h00838333; // ADD x6, x7, x8
//I_Mem[13] = 32'h40B504B3; // SUB x9, x10, x11
//I_Mem[14] = 32'h00E6F633; // AND x12, x13, x14
//I_Mem[15] = 32'h011867B3; // OR  x15, x16, x17
//I_Mem[16] = 32'h01498933; // ADD x18, x19, x20
//I_Mem[17] = 32'h417B0AB3; // SUB x21, x22, x23

I_Mem[18] = 32'h01ACFC33; // AND x24, x25, x26
I_Mem[19] = 32'h01DE6DB3; // OR  x27, x28, x29
I_Mem[20] = 32'h001F8F33; // ADD x30, x31, x1
I_Mem[21] = 32'h40418133; // SUB x2, x3, x4
I_Mem[22] = 32'h007372B3; // AND x5, x6, x7
I_Mem[23] = 32'h00A4E433; // OR  x8, x9, x10


// S-TYPE INSTRUCTIONS: SW

I_Mem[24] = 32'h00102023; // SW x1, 0(x0)
I_Mem[25] = 32'h00202223; // SW x2, 4(x0)
I_Mem[26] = 32'h00302423; // SW x3, 8(x0)
I_Mem[27] = 32'h00402623; // SW x4, 12(x0)
I_Mem[28] = 32'h00502823; // SW x5, 16(x0)
I_Mem[29] = 32'h00602A23; // SW x6, 20(x0)
I_Mem[30] = 32'h00702C23; // SW x7, 24(x0)
I_Mem[31] = 32'h00802E23; // SW x8, 28(x0)
I_Mem[32] = 32'h02902023; // SW x9, 32(x0)
I_Mem[33] = 32'h02A02223; // SW x10, 36(x0)
I_Mem[34] = 32'h02B02423; // SW x11, 40(x0)
I_Mem[35] = 32'h02C02623; // SW x12, 44(x0)
I_Mem[36] = 32'h02D02823; // SW x13, 48(x0)
I_Mem[37] = 32'h02E02A23; // SW x14, 52(x0)
I_Mem[38] = 32'h02F02C23; // SW x15, 56(x0)
I_Mem[39] = 32'h03002E23; // SW x16, 60(x0)


// I-TYPE LOAD INSTRUCTIONS: LW

I_Mem[40] = 32'h00002083; // LW x1, 0(x0)
I_Mem[41] = 32'h00402103; // LW x2, 4(x0)
I_Mem[42] = 32'h00802183; // LW x3, 8(x0)
I_Mem[43] = 32'h00C02203; // LW x4, 12(x0)
I_Mem[44] = 32'h01002283; // LW x5, 16(x0)
I_Mem[45] = 32'h01402303; // LW x6, 20(x0)
I_Mem[46] = 32'h01802383; // LW x7, 24(x0)
I_Mem[47] = 32'h01C02403; // LW x8, 28(x0)
I_Mem[48] = 32'h02002483; // LW x9, 32(x0)
I_Mem[49] = 32'h02402503; // LW x10, 36(x0)
I_Mem[50] = 32'h02802583; // LW x11, 40(x0)
I_Mem[51] = 32'h02C02603; // LW x12, 44(x0)
I_Mem[52] = 32'h03002683; // LW x13, 48(x0)
I_Mem[53] = 32'h03402703; // LW x14, 52(x0)
I_Mem[54] = 32'h03802783; // LW x15, 56(x0)
I_Mem[55] = 32'h03C02803; // LW x16, 60(x0)


// MORE R-TYPE INSTRUCTIONS: ADD, SUB, AND, OR

I_Mem[56] = 32'h00D605B3; // ADD x11, x12, x13
I_Mem[57] = 32'h41078733; // SUB x14, x15, x16
I_Mem[58] = 32'h013978B3; // AND x17, x18, x19
I_Mem[59] = 32'h016AEA33; // OR  x20, x21, x22
I_Mem[60] = 32'h019C0BB3; // ADD x23, x24, x25
I_Mem[61] = 32'h41CD8D33; // SUB x26, x27, x28
I_Mem[62] = 32'h01FF7EB3; // AND x29, x30, x31


// BRANCH INSTRUCTION

I_Mem[63] = 32'h00000063; // BEQ x0, x0, 0
    end

    // Read instruction
    always @(*) begin
        if (reset)
            instruction_out = 32'b0;
        else
            instruction_out = I_Mem[read_address[7:2]];
    end

endmodule