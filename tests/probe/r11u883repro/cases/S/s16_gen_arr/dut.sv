module t(input clk);
  for (genvar i = 0; i < 2; i++) begin : g
    reg signed [7:0] m [3:0];
    always @(posedge clk) m[0] <= m[1];
  end
endmodule
