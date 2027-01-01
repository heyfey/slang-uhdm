module t(input clk, output var logic signed [7:0] o [1:0]);
  always_ff @(posedge clk) o[0] <= o[1];
endmodule
