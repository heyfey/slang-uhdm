package p;
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic e;
  } e_t;
  typedef struct {
    logic a;
    e_t f;
  } t_t;
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  p::t_t v;
  assign v.f.m[0].x = d;
  assign q = v.f.m[0].x;
endmodule
