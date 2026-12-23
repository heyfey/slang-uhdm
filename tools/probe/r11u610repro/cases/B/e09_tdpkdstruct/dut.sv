typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t; typedef s_t [1:0] sa_t;
module sub(input sa_t p [2], output sa_t q [2]);
  assign q = p;
endmodule
module dut(input sa_t a [2], output sa_t y [2], output sa_t z [2], output sa_t w [2], output int bw);
  sa_t n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
