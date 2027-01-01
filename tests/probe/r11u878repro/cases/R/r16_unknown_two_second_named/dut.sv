module top(input [3:0] k0, output [3:0] k1, output [3:0] k2);
  foo a1 (k0, k1, 8'h1),
      a2 (.i(k1), .o(k2), .r(8'h2));
endmodule
