module top(input a, c, output y, z);
  not #(1e1) n0 (y, a);
  assign z = a;
endmodule
