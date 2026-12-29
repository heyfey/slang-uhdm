module top(input a, c, output y, z);
  and #(0.5, 1.5) a0 (y, a, c);
  assign z = a;
endmodule
