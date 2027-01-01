module top(input [3:0] k0, output [3:0] k1);
  foo a1 (k0, (* keep *) k1, 8'h1);
endmodule
