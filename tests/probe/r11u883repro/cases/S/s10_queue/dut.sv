module t(input clk);
  logic signed [7:0] m [$];
  initial m.push_back(1);
endmodule
