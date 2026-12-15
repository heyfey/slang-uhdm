package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; #(parameter int N = 4) (output t_t b);
  assign b = N;
endmodule
module dut (output logic [3:0] b);
  leaf #(.N(3)) u (.b(b));
endmodule
