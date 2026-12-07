typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t [1:0] p [2], output s_t [1:0] q [2]);
  assign q = p;
endmodule
module dut(input s_t [1:0] a [2], output s_t [1:0] y [2], output s_t [1:0] z [2], output s_t [1:0] w [2], output int bw);
  s_t [1:0] n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
