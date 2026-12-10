package p;
  typedef logic [1:0] t;
endpackage
module dut #(parameter int N = 4) (input p::t [N-1:0] a, output logic [7:0] b);
  assign b = a;
endmodule
