package p;
  typedef enum {A, B} e_t;
  parameter int W = $bits(e_t);
endpackage
module top (output int o);
  import p::*;
  logic [W-1:0] r;
  assign r = '0;
  assign o = r;
endmodule
