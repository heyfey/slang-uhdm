module top #(parameter int N = 2) (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] x; logic y; } m[N];
    logic b;
  } t_t;
  t_t v;
  assign v.m[0].x = d;
  assign q = v.m[0].x;
endmodule
