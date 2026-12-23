package p;
  typedef struct packed signed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module top();
  import p::*;
  s_t v;
  p::s_t w;
endmodule
