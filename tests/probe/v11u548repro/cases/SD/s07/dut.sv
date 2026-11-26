package p;
  typedef struct packed { logic [6:0] b; logic t; } t;
endpackage
module dut(input p::t x [2][2], output logic [7:0] o);
  assign o = x[1][1];
endmodule
