typedef logic [3:0] t4;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(t4'(18))) u(); endmodule
