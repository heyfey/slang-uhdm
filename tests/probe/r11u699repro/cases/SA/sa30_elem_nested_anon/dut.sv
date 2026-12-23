module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    logic p;
    struct {
      logic [2:0] c;
      struct {
        struct { logic [3:0] x; logic y; } lo;
        logic e;
      } m[2];
    } r;
  } t_t;
  t_t v;
  assign v.r.m[0].lo.x = d;
  assign q = v.r.m[0].lo.x;
endmodule
