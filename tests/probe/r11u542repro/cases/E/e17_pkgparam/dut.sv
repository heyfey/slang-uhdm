package p;
  parameter int D = 16;
endpackage
module dut (
  input  logic [$clog2(p::D):0] a,
  output logic [$clog2(p::D):0] b);
  assign b = a;
endmodule
