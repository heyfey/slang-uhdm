module top(input [3:0] k0, output [3:0] k1);
  foo a1 ((* keep *) k0, k1, 8'h1);
endmodule
