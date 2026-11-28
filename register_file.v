module register_file(clk, reset, regWrite, Rs1, Rs2, Rd, Write_data, read_data1, read_data2);
input clk, reset, regWrite;
input [4:0] Rs1, Rs2, Rd;
input [31:0] Write_data;
output [31:0] read_data1, read_data2;

reg [31:0] Registers [31:0];
initial begin
Registers[0] = 0;
Registers[1] = 4;
Registers[2] = 6;
Registers[3] = 40;
Registers[4] = 44;
Registers[5] = 35;
Registers[6] = 35;
Registers[7] = 68;
Registers[8] = 68;
Registers[9] = 80;
Registers[10] = 65;
Registers[11] = 32;
Registers[12] = 30;
Registers[13] = 55;
Registers[14] = 43;
Registers[15] = 56;
Registers[16] = 76;
Registers[17] = 46;
Registers[18] = 98;
Registers[19] = 90;
Registers[20] = 57;
Registers[21] = 72;
Registers[22] = 16;
Registers[23] = 15;
Registers[24] = 19;
Registers[25] = 20;
Registers[26] = 30;
Registers[27] = 80;
Registers[28] = 88;
Registers[29] = 41;
Registers[30] = 86;
Registers[31] = 61;
end

integer k;
always @ (posedge clk or posedge reset)
begin
if (reset)
begin
for (k=0; k<32; k=k+1) begin
	Registers[k] <= 32'b00;
	end
end
else if (regWrite && Rd!=0) begin
	Registers[Rd] <= Write_data;
end
end
assign read_data1 = Registers[Rs1];
assign read_data2 = Registers[Rs2];
endmodule
