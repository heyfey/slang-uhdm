module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] x [2]; logic y; } m[2];
    logic b;
  } t_t;
  t_t v;
  assign v.m[0].x[1] = d;
  assign q = v.m[0].x[1];
endmodule
