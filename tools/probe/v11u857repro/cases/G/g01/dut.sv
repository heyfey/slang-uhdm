module top(input a, c, output y, z);
  not #(1.5) n0 (y, a), n1 (z, a);
endmodule
