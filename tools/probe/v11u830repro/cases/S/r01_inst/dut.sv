typedef struct packed {
  logic n;
  logic [3:0] s;
} r_t;
module m (input logic a);
  r_t q [0:3];
  assign q[0].n = a;
endmodule
module top (input logic a, output logic o);
  m u (.a(a));
  assign o = u.q[0   ].n;
endmodule
