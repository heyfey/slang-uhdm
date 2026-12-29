module top(input a, c, output y, z);
  not #(2+3) n0 (y, a);
  assign z = a;
endmodule
