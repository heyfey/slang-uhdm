module c #(parameter int P = 0) (); endmodule
module top; c #(.P(16'(4 + 4))) u(); endmodule
