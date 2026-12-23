module dut #(parameter int W = 4) (input logic clk, input logic [2*W-1:0] d, output logic [2*W-1:0] q [2]);
  always_ff @(posedge clk) q[1][0+:2*W] <= d;
endmodule
