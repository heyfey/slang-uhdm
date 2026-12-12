module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct {
      struct { logic [3:0] x; logic y; } lo;
      logic e;
    } m[2];
    logic b;
  } t_t;
  t_t v;
  assign v.m[0].lo.x = d;
  assign q = v.m[0].lo.x;
endmodule
