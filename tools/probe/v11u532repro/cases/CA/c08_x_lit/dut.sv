
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(32'(4'bx01))) u(); endmodule
