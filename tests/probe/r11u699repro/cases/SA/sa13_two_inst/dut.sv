module sub (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic b;
  } t_t;
  t_t v;
  assign v.m[0].x = d;
  assign q = v.m[0].x;
endmodule
module top (input logic [3:0] d, output logic [3:0] q1, q2);
  sub u1 (.d(d), .q(q1));
  sub u2 (.d(d), .q(q2));
endmodule
