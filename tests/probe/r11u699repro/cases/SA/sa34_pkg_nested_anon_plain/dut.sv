package p;
  typedef struct {
    logic a;
    struct {
      logic [2:0] c;
      struct { logic [3:0] x; logic y; } m;
    } r;
  } t_t;
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  p::t_t v;
  assign v.r.m.x = d;
  assign q = v.r.m.x;
endmodule
