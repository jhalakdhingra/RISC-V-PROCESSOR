module PC_adder4 (outPC, outadder);
input [31:0] outPC;
output [31:0] outadder;

assign outadder= outPC+ 32'd4;
endmodule 
