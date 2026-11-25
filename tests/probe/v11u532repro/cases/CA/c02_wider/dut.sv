
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(40'(1))) u(); endmodule
