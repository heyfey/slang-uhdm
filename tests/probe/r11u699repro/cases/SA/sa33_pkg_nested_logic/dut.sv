package p;
  typedef struct {
    logic a;
    struct {
      logic [2:0] c;
      logic [3:0] m[2];
    } r;
  } t_t;
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  p::t_t v;
  assign v.r.m[0] = d;
  assign q = v.r.m[0];
endmodule
