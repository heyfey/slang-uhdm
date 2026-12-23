typedef logic [7:0] b_t;
module sub(input b_t p [2], output b_t q [2]);
  assign q = p;
endmodule
module dut(input b_t a [2], output b_t y [2], output b_t z [2], output b_t w [2], output int bw);
  b_t n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
