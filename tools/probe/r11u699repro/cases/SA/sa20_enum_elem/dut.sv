module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    enum logic [1:0] {EA, EB} m[2];
    logic b;
  } t_t;
  t_t v;
  assign q = {d[3:2], v.m[0]};
endmodule
