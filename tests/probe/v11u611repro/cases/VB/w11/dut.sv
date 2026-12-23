module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] q [2]);
  always_ff @(posedge clk) q[1][0+:W/2] <= d[3:0];
endmodule
module top(input logic clk, input logic [15:0] d, output logic [15:0] q [2]);
  dut #(.W(16)) u(.clk(clk), .d(d), .q(q));
endmodule
