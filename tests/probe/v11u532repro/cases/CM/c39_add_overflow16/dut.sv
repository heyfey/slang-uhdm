localparam logic [15:0] A = 16'hffff; localparam logic [15:0] B = 16'h0003;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(16'(A + B))) u(); endmodule
