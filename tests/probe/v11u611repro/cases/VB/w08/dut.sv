module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] q [2]);
  logic [W-1:0] m [2];
  always_ff @(posedge clk) m[1][0+:W/2] <= d[3:0];
  assign q = m;
endmodule
