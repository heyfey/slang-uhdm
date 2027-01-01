module t(input clk);
  logic signed [7:0] m [1:0] = {8'd1, 8'd2};
  always @(posedge clk) m[0] <= m[1];
endmodule
