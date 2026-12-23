module top (input logic [3:0] d, output logic [3:0] q [2]);
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic b;
  } t_t;
  t_t v;
  for (genvar i = 0; i < 2; i++) begin : g
    assign v.m[i].x = d;
    assign q[i] = v.m[i].x;
  end
endmodule
