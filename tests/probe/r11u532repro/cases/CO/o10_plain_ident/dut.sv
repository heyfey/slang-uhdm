module c #(parameter P = 32'h0) (); endmodule
module top; localparam logic [15:0] A = 16'h1234; c #(.P(32'(A))) u(); endmodule
