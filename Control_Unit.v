module control_unit (input [6:0] instruction, output reg branch, memread, memtoreg, memwrite, ALUsrc, RegWrite, output reg [1:0] ALUop);

always@(*)
begin
case(instruction)
	7'b0110011: {ALUsrc, memtoreg, RegWrite, memread, memwrite, branch, ALUop}=8'b001000_10; //for R TYPE INSTRUCTION
	7'b0000011: {ALUsrc, memtoreg, RegWrite, memread, memwrite, branch, ALUop}=8'b111100_00; //FOR LOAD TYPE INSTRUCTION (LD)
	7'b0100011: {ALUsrc, memtoreg, RegWrite, memread, memwrite, branch, ALUop}=8'b100010_00; // FOR STORE TYPE INSTRUCTION (SD), it should be 8'b1x001000 but we will use 0 in place of x
	7'b1100011: {ALUsrc, memtoreg, RegWrite, memread, memwrite, branch, ALUop}=8'b000001_01; //FOR BRANCH INSTRUCTION (BEQ), 8'b0x0001_01
	default: {ALUsrc, memtoreg, RegWrite, memread, memwrite, branch, ALUop}=8'b00000000;
endcase
end
endmodule



