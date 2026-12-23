module top #(parameter int N = 2) (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    logic [3:0] m[N];
    logic b;
  } t_t;
  t_t v;
  assign v.m[0] = d;
  assign q = v.m[0];
endmodule
