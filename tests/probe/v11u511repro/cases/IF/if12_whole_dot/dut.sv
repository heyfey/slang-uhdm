module top;
  int t, y;
  always_comb if (t matches .v &&& v > 3) y = v; else y = 0;
endmodule
