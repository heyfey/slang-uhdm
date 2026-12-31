module m(input a, output [1:0] zz, output y);
  assign n = a;
  and g[1:0] (zz, n, a);
  buf g2(y, n);
endmodule
