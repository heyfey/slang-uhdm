
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(unsigned'(-1))) u(); endmodule
