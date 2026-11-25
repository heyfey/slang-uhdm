module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(16'(5 + 3))) u(); endmodule
