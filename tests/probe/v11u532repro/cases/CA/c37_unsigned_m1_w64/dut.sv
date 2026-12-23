
module c #(parameter P = 64'h0) (); endmodule
module top; c #(.P(unsigned'(-1))) u(); endmodule
