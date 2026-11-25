
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(shortint'(70000))) u(); endmodule
