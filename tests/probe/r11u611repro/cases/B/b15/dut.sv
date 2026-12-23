module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] q [2], output logic [W-1:0] r);
  always_ff @(posedge clk) q[1][0+:W/2] <= d[3:0];
endmodule
