package p;
  logic signed [7:0] m [3:0];
endpackage
module t(input clk);
  always @(posedge clk) p::m[0] <= p::m[1];
endmodule
