module dut #(parameter int Depth = 8) (
  input  [$clog2(Depth):0] a,
  output [$clog2(Depth):0] b);
  assign b = a;
endmodule
