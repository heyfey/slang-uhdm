module m (input logic a);
  logic [3:0] q [0:3];
  logic [3:0] r;
  assign r = q[1];
endmodule
module top (input logic a, output logic [3:0] o);
  m u (.a(a));
  assign o = u.q[1   ];
endmodule
