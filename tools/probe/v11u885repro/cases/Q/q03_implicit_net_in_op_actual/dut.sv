module t(input clk);
  rd u(.clk(clk), .data(~imp));
endmodule
module rd(input clk, input data);
endmodule
