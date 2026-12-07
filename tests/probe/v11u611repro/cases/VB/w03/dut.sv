module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] q [2]);
  localparam int L = W;
  always_ff @(posedge clk) q[1][0+:L/2] <= d[3:0];
endmodule
