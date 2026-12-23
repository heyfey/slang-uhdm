module dut #(parameter int D = 8) (input logic [3:0] a, output logic [3:0] b);
  logic [7:0] m [4];
  logic [$size(m):0] x;
  assign x = {1'b0, a};
  assign b = x[3:0];
endmodule
