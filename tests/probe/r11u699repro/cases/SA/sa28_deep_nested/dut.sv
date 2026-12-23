module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    logic p;
    struct {
      logic [2:0] c;
      struct {
        logic e;
        struct { logic [3:0] x; logic y; } m[2];
      } s;
    } r;
  } t_t;
  t_t v;
  assign v.r.s.m[0].x = d;
  assign q = v.r.s.m[0].x;
endmodule
