module ImmGen(opcode, instruction, ImmExt);
input [6:0] opcode;
input [31:0] instruction;
output reg [31:0] ImmExt; //sign extended output

always @(*)
begin
	case(opcode)
	7'b0000011: ImmExt = {{20{instruction[31]}}, instruction[31:20]}; // for I type instructions, the opcode is 7'b0000011 and the immediate bits are from 31:20 (LW)
	7'b0100011: ImmExt = {{20{instruction[31]}}, instruction[31:25], instruction [11:7]}; //for store type instructions like sw, the opcode is 0100011 and the immediate data bits are from 31:25 and 11:7
	7'b1100011: ImmExt = {{19{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8],1'b0};// for branch instructions, 1'b0 has been concatenated at the end because branch offset are multiple of 2
	default: ImmExt= 32'b0;
	endcase
end
endmodule
