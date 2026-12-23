module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] q [2]);
  always_ff @(posedge clk) q[1][0+:$clog2(W)] <= d[2:0];
endmodule
