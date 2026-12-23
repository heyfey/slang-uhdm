module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    logic p;
    struct {
      logic [2:0] c;
      struct {
        logic e;
        logic [3:0] m[2];
      } s;
    } r;
  } t_t;
  t_t v;
  assign v.r.s.m[0] = d;
  assign q = v.r.s.m[0];
endmodule
