//All the modules have been instanciated here.
module top(clk,reset);
input clk, reset;

wire [31:0] PC_top, instruction_top, mux1_out, adder1_out, mux2_out, read_data1, read_data2, ImmExt_top, sumout_top, mux3_out, ALUresult_top, memdataout_top;
wire zeroflag_top, sel1_top;
wire branch_top, memread_top, memtoreg_top, memwrite_top, ALUsrc_top, regwrite; 
wire [1:0] ALUop_top;
wire [3:0] control_out_top;
//instanciating program counter
program_counter PC(.clk(clk), .reset(reset), .pc_in(mux1_out), .pc_out(PC_top));

//instanciating PC_adder
PC_adder4 PCadder(.outPC(PC_top), .outadder(adder1_out));

//instanciating instruction memory
instruction_memory IM(.clk(clk), .reset(reset), .read_address(PC_top), .instruction_out(instruction_top)); 

//instanciating register file
register_file RF(.clk(clk), .reset(reset), .regWrite(regwrite), .Rs1(instruction_top[19:15]), .Rs2(instruction_top[24:20]), .Rd(instruction_top[11:7]), .Write_data(mux2_out), .read_data1(read_data1), .read_data2(read_data2));

//instanciating immediate generator
ImmGen IG(.opcode(instruction_top[6:0]), .instruction(instruction_top), .ImmExt(ImmExt_top));

//instanciating control unit module
control_unit CU(.instruction(instruction_top[6:0]), .branch(branch_top), .memread(memread_top), .memtoreg(memtoreg_top), .ALUop(ALUop_top), .memwrite(memwrite_top), .ALUsrc(ALUsrc_top), .RegWrite(regwrite));

//instanciating ALU unit
ALU_unit ALUUNIT(.A(read_data1), .B(mux3_out), .control(control_out_top), .ALU_result(ALUresult_top), .zeroflag(zeroflag_top));

//instanciating ALU control
alu_control ALUC(.ALUop(ALUop_top), .func3(instruction_top[14:12]), .func7(instruction_top[30]), .control_out(control_out_top));

//instanciating data memory
data_memory DM(.clk(clk), .reset(reset), .memwrite(memwrite_top), .memread(memread_top), .read_address(ALUresult_top), .write_data(read_data2), .memdata_out(memdataout_top));

//instanciating mux units
mux1 M1(.sel1(sel1_top), .A1(adder1_out),.B1(sumout_top), .mux1_out(mux1_out)); //for adder unit 
mux2 M2(.sel2(memtoreg_top), .A2(ALUresult_top),.B2(memdataout_top), .mux2_out(mux2_out)); //data memory mux
mux3 M3(.sel3(ALUsrc_top), .A3(read_data2),.B3(ImmExt_top), .mux3_out(mux3_out)); //for ALU UNIT

//instanciating and gate
and_logic A1(.branch(branch_top), .zero(zeroflag_top), .andout(sel1_top));

//instanciating adder
adder ADD(.in1(PC_top), .in2(ImmExt_top), .sumout(sumout_top));

endmodule
