typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
module sub(input u_t p [2], output u_t q [2]);
  assign q = p;
endmodule
module dut(input u_t a [2], output u_t y [2], output u_t z [2], output u_t w [2], output int bw);
  u_t n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
