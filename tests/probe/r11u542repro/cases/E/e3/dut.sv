module dut #(parameter int Depth = 8) (
  input  logic [$clog2(Depth):0] a,
  output logic [$clog2(Depth):0] b);
  localparam int PTR_WIDTH = $clog2(Depth) + 1;
  assign b = a;
endmodule
