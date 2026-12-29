module top(input a, c, output y, z);
  not #(1.5_0) n0 (y, a);
  assign z = a;
endmodule
