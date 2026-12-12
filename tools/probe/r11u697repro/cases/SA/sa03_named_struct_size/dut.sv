module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct { logic [3:0] x; logic y; } e_t;
  typedef struct {
    e_t m[2];
    logic b;
  } t_t;
  t_t v;
  assign v.m[0].x = d;
  assign q = v.m[0].x;
endmodule
