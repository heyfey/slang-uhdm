module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(int'(7 + 1))) u(); endmodule
