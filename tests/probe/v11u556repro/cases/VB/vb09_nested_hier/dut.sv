int cnt;
module leaf(input logic clk);
  always @(posedge clk) cnt <= cnt + 1;
endmodule
module mid(input logic clk);
  leaf l(.clk(clk));
  initial $display(cnt);
endmodule
module top(input logic clk);
  mid m1(.clk(clk));
  mid m2(.clk(clk));
endmodule
