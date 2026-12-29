module top(input a, c, output y, z);
  not #(1_000) n0 (y, a);
  assign z = a;
endmodule
