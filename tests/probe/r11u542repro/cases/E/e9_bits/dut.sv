module dut #(parameter int Depth = 8) (
  input  logic [$bits(Depth):0] a,
  output logic [$bits(Depth):0] b);
  assign b = a;
endmodule
