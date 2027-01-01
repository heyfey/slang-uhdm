module t #(parameter P = 1) (input clk);
  if (P == 1) begin : g
    logic signed [7:0] m [1:0];
    always @(posedge clk) m[0] <= m[1];
  end
endmodule
