
module c #(parameter P = 64'h0) (); endmodule
module top; c #(.P(int'(-1))) u(); endmodule
