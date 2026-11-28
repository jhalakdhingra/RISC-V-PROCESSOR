module alu_control(input [1:0] ALUop, input [2:0] func3, input func7,
                   output reg [3:0] control_out);
always @(*) begin
    case (ALUop)
        2'b00: control_out = 4'b0010;              // LW/SW: add
        2'b01: control_out = 4'b0110;              // BEQ: subtract
        2'b10: case ({func7, func3})               // R-type
                 4'b0_000: control_out = 4'b0010;  // ADD
                 4'b1_000: control_out = 4'b0110;  // SUB
                 4'b0_111: control_out = 4'b0000;  // AND
                 4'b0_110: control_out = 4'b0001;  // OR
                 default:  control_out = 4'b0000;
               endcase
        default: control_out = 4'b0000;
    endcase
end
endmodule