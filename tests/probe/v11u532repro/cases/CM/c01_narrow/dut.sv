
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(8'(300))) u(); endmodule
