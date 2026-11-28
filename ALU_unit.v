module ALU_unit(input signed [31:0] A, B, input [3:0] control, output reg signed [31:0] ALU_result, output zeroflag);

always@(*)
begin
case(control)
4'b0000: begin ALU_result= A&B; end
4'b0001: begin ALU_result= A|B; end
4'b0010: begin ALU_result= A+B; end
4'b0110: begin ALU_result= A-B; end
default: begin ALU_result = 32'b0; end
endcase
end
assign zeroflag=(ALU_result==0);
endmodule

