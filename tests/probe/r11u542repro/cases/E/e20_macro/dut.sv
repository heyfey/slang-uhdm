`define LG(x) $clog2(x)
module dut #(parameter int Depth = 8) (
  input  logic [`LG(Depth):0] a,
  output logic [`LG(Depth):0] b);
  assign b = a;
endmodule
