
module sub(input int p [2], output int q [2]);
  assign q = p;
endmodule
module dut(input int a [2], output int y [2], output int z [2], output int w [2], output int bw);
  int n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
