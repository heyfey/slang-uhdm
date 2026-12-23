module sub (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic b;
  } t_t;
  t_t v;
  assign v.m[0].x = d;
  assign q = v.m[0].x;
endmodule
module top (input logic [3:0] d, output logic [3:0] q [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.d(d), .q(q[i]));
  end
endmodule
