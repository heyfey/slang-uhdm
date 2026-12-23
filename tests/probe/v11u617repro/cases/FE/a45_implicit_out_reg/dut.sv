module top #(parameter int W = 5) (input logic clk, input logic [W-1:0] a, output reg [W-1:0] q);
  always @(posedge clk) foreach (a[k]) q[k] <= a[k];
endmodule
