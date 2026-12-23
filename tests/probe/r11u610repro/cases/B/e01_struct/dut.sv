typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t p [2], output s_t q [2]);
  assign q = p;
endmodule
module dut(input s_t a [2], output s_t y [2], output s_t z [2], output s_t w [2], output int bw);
  s_t n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
