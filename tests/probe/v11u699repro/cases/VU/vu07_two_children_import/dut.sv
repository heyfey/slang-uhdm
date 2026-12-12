package p;
  typedef struct {
    logic a;
    struct { logic [3:0] g; } top[3];
  } t_t;
endpackage
module child (input logic [3:0] d, output logic [3:0] q);
  import p::*;
  t_t v;
  assign v.top[2].g = d;
  assign q = v.top[2].g;
endmodule
module top (input logic [3:0] d, output logic [3:0] q0, output logic [3:0] q1);
  p::t_t w;
  child c0 (.d(d), .q(q0));
  child c1 (.d(~d), .q(q1));
endmodule
