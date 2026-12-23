package p;
  typedef logic [2:0] n_t;
  typedef struct {
    logic a;
    struct {
      n_t c;
      struct {
        logic [3:0] x;
        struct { logic z; n_t k; } deep[2];
      } m[2];
      logic [3:0] plain[2];
    } r;
    struct { logic [3:0] g; } top[3];
  } t_t;
endpackage
module child (input logic [3:0] d, output logic [3:0] q);
  import p::*;
  t_t v;
  assign v.r.m[1].x = d;
  assign v.r.m[0].deep[1].k = d[2:0];
  assign v.top[2].g = d;
  assign q = v.r.m[1].x ^ v.top[2].g;
endmodule
module top (input logic [3:0] d, output logic [3:0] q0, output logic [3:0] q1, output logic [3:0] q2);
  p::t_t w;
  assign w.r.plain[1] = d;
  assign w.r.m[0].x = d;
  assign q2 = w.r.plain[1] | w.r.m[0].x;
  child c0 (.d(d), .q(q0));
  child c1 (.d(~d), .q(q1));
endmodule
