package p;
  parameter int W = 6;
  typedef enum logic [W-1:0] {A0, A1, A2} k_t;
endpackage
module sub;
  p::k_t v[2] = '{p::A2, p::A1};
endmodule
module top;
  sub a();
  sub b();
endmodule
