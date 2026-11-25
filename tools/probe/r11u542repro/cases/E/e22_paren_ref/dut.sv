module dut #(parameter int Depth = 3) (
  input  logic [(Depth):0] a,
  output logic [(Depth):0] b);
  assign b = a;
endmodule
