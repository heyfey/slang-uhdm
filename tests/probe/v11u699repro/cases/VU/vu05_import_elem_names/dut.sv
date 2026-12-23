package p;
  typedef struct {
    logic a;
    struct { logic [3:0] g; } top[3];
  } t_t;
endpackage
module top import p::*; (input logic [3:0] d, output logic [3:0] q);
  t_t v;
  assign v.top[2].g = d;
  assign q = v.top[2].g;
endmodule
