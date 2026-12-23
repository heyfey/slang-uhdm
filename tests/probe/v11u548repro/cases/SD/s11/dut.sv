package p;
  typedef struct packed { logic [6:0] b; logic t; } t;
endpackage
module dut(input logic [7:0] x, output logic [7:0] o);
  p::t m1[2][4];
  always_ff @(posedge x[0]) m1[0][0] <= x;
  assign o = m1[0][0];
endmodule
