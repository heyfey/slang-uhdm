module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] x; logic y; } m;
    logic b;
  } t_t;
  t_t v;
  assign v.m.x = d;
  assign q = v.m.x;
endmodule
