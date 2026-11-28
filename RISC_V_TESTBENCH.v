`timescale 1ns/1ps

module test;

reg clk, reset;

top dut(
    .clk(clk),
    .reset(reset)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Reset and simulation
initial begin

    reset = 1;

    #12;
    reset = 0;

    // Initialize registers for testing
    	dut.RF.Registers[0]  = 0;
	dut.RF.Registers[1] = 4;
	dut.RF.Registers[2] = 6;
	dut.RF.Registers[3] = 40;
	dut.RF.Registers[4] = 44;
	dut.RF.Registers[5] = 35;
	dut.RF.Registers[6] = 35;
	dut.RF.Registers[7] = 68;
	dut.RF.Registers[8] = 68;
	dut.RF.Registers[9] = 80;
	dut.RF.Registers[10] = 65;
	dut.RF.Registers[11] = 32;
	dut.RF.Registers[12] = 30;
	dut.RF.Registers[13] = 55;
	dut.RF.Registers[14] = 43;
	dut.RF.Registers[15] = 56;
	dut.RF.Registers[16] = 76;
	dut.RF.Registers[17] = 46;
	dut.RF.Registers[18] = 98;
	dut.RF.Registers[19] = 90;
	dut.RF.Registers[20] = 57;
	dut.RF.Registers[21] = 72;
	dut.RF.Registers[22] = 16;
	dut.RF.Registers[23] = 15;
	dut.RF.Registers[24] = 19;
	dut.RF.Registers[25] = 20;
	dut.RF.Registers[26] = 30;
	dut.RF.Registers[27] = 80;
	dut.RF.Registers[28] = 88;
	dut.RF.Registers[29] = 41;
	dut.RF.Registers[30] = 86;
	dut.RF.Registers[31] = 61;
	
    #800;

    $finish;

end

// Display important signals
initial begin

    $monitor("Time=%0t | PC=%0h | Instruction=%0h | ALU Result=%0d | RegWrite=%0b | MemWrite=%0b | MemRead=%0b | ZeroFlag=%0b | PC Input= %0b | PC Adder Output=%0b | Write data signal=%0b | Read_data1=%0b | Read_data2=%0b | ImmExt_output=%0b | Adder_output=%0b | ALUinput=%0b | Data memory output=%0b | AND gate output=%0b | CU branch output=%0b | CU memtoreg output=%0b | ALUSrc=%0b | ALUOp=%0b | Control unit OP=%0b",
        $time,
        dut.PC_top,
        dut.instruction_top,
        $signed (dut.ALUresult_top),
        dut.regwrite,
        dut.memwrite_top, dut.memread_top,
        dut.zeroflag_top,
 	dut.mux1_out, dut.adder1_out, 
	dut.mux2_out, dut.read_data1, dut.read_data2, 
	dut.ImmExt_top, dut.sumout_top, 
	dut.mux3_out, dut.memdataout_top, dut.sel1_top, dut.branch_top, dut.memtoreg_top,
 	dut.ALUsrc_top, dut.ALUop_top, dut.control_out_top
    );

end

endmodule
