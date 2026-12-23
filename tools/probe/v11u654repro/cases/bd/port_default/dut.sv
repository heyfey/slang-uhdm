package p;
  typedef enum {A0, A1, A2} k_t;
endpackage
module sub import p::*; (input k_t pv[2] = '{A2, A1});
endmodule
module top;
  sub u();
endmodule
