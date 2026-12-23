package p;
  typedef enum logic [3:0] {A0, A1, A2} k_t;
  logic [7:0] v[2] = '{A2, A1};
endpackage
module top;
  import p::*;
endmodule
