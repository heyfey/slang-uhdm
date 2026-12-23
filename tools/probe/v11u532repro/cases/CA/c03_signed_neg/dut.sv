
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(signed'(4'hf))) u(); endmodule
