module t(input clk, output reg signed [7:0] o [1:0]);
  always @(posedge clk) o[0] <= o[1];
endmodule
