module top(input [3:0] k0, output [3:0] k1, output [3:0] k2);
  foo a1 (k0, k1, 8'h1),
      a2 (k1, k2, 8'h2),
      a3 (k2, , 8'h4);
endmodule
