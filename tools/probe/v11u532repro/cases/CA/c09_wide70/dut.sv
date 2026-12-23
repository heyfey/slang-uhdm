
module c #(parameter P = 70'h0) (); endmodule
module top; c #(.P(70'(1))) u(); endmodule
