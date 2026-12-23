package p;
  typedef struct {
    logic [3:0] m[2];
    logic b;
  } t_t;
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  p::t_t v;
  assign v.m[0] = d;
  assign q = v.m[0];
endmodule
