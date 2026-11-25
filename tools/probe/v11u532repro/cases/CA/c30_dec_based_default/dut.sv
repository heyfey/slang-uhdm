
module c #(parameter P = 'd4) (); endmodule
module top; c #(.P(8'(9))) u(); endmodule
