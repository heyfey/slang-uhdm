module dut (
  input  logic [$clog2(8):0] a,
  output logic [$clog2(8):0] b);
  assign b = a;
endmodule
