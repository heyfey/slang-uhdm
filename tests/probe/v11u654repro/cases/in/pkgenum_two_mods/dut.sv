package p;
  typedef enum logic [2:0] {A0, A1, A2} k_t;
endpackage
module m1;
  p::k_t v[2] = '{p::A2, p::A1};
endmodule
module m2;
  p::k_t w[2] = '{p::A1, p::A0};
endmodule
module top;
  m1 a();
  m2 b();
endmodule
