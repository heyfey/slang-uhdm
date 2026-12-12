package p;
  typedef logic [2:0] n_t;
  typedef struct {
    logic a;
    struct {
      n_t c;
      logic [3:0] x;
    } r;
  } t_t;
endpackage
module child (input logic [3:0] d, output logic [3:0] q);
  import p::*;
  t_t v;
  assign v.r.x = d;
  assign q = v.r.x;
endmodule
module top (input logic [3:0] d, output logic [3:0] q0);
  child c0 (.d(d), .q(q0));
endmodule
