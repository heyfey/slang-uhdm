package p;
  parameter int W = 8;
  typedef logic [$clog2(W)-1:0] t_t;
endpackage
module top (input p::t_t s, output logic b);
  assign b = s[0];
endmodule
