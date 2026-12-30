module top(input a, input b, input c, output o1, output o2, output o3);
  wire n;
  shade s1 (o1, a, b), s2 (o2, n, c);
  shade s3 (o3, a, c);
  shade_w #(2) s4 (n, b, c);
endmodule
