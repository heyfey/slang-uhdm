package p;
  typedef struct packed { logic [6:0] b; logic t; } t;
endpackage
module dut(input logic [7:0] x, output logic [7:0] o);
  wire p::t w [2][2];
  assign w[0][0] = x;
  assign w[0][1] = x;
  assign w[1][0] = x;
  assign w[1][1] = ~x;
  assign o = w[1][1];
endmodule
