module dut #(parameter int Depth = 8) (
  input  logic [$clog2(Depth)-1:0] a,
  output logic [$clog2(Depth)-1:0] b);
  assign b = a;
endmodule
