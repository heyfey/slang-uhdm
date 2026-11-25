package pk; localparam int A = 9; endpackage
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(32'(pk::A + 1))) u(); endmodule
