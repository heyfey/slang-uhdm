
module c #(parameter P = 1) (); endmodule
module top; c #(.P(8'(7))) u(); endmodule
