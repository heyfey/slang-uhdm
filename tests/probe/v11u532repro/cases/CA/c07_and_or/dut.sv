localparam logic [3:0] A = 4'h6; localparam logic [3:0] B = 4'h3;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(32'(A & B | 4'h8))) u(); endmodule
