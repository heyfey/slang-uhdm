module c #(parameter P = 32'h0, parameter Q = 16'h1) (); endmodule
module top; c #(16'(~4'h1), 32'(3)) u(); endmodule
