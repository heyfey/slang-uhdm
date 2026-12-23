
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(byte'(200))) u(); endmodule
