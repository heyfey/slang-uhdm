typedef enum logic [1:0] { A, B, C } e_t;
module sub(input e_t p [2], output e_t q [2]);
  assign q = p;
endmodule
module dut(input e_t a [2], output e_t y [2], output e_t z [2], output e_t w [2], output int bw);
  e_t n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
