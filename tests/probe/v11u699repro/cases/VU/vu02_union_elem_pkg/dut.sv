package p;
  typedef struct {
    union { logic [3:0] w; logic [1:0] n; } un[2];
    logic b;
  } t_t;
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  p::t_t v;
  assign v.un[1].w = d;
  assign q = v.un[1].w;
endmodule
