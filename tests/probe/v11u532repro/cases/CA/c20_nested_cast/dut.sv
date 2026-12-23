
module c #(parameter P = 16'h0) (); endmodule
module top; c #(.P(16'(8'(300)))) u(); endmodule
