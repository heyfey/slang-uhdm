
module c #(parameter P = 1'b1) (); endmodule
module top; c #(.P(4'(3))) u(); endmodule
