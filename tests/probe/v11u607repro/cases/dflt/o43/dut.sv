module top(input logic clk, input int i, output int y);
  task automatic t(input int p, output int r, input int q = 3);
    r = p + q;
  endtask
  always_ff @(posedge clk) t(i, y);
endmodule
