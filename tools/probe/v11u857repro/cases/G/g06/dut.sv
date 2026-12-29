module top(input a, c, output y, z);
  not #('h5) n0 (y, a);
  assign z = a;
endmodule
