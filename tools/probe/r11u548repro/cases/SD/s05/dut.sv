package p;
  typedef struct packed { logic [6:0] b; logic t; } t;
endpackage
module dut(input logic [7:0] x, output logic [7:0] o);
  p::t m1[2][4] = '{default: 8'h5};
  assign o = m1[1][3] ^ x;
endmodule
