
module c #(parameter P = 64'h0) (); endmodule
module top; c #(.P(8'(300))) u(); endmodule
