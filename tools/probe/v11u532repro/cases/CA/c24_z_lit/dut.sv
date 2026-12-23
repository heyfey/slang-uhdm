
module c #(parameter P = 8'h0) (); endmodule
module top; c #(.P(8'(4'bz))) u(); endmodule
