module top(input logic clk, input logic [7:0] a);
  assert property (@(posedge clk) a inside {[8'd100 +/- 8'd5]});
endmodule
