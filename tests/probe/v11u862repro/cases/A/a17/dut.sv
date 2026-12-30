module m(input clk, input [3:0] a);
  wire [3:0] a;
  always @(posedge clk) assert (a == 4'd0);
endmodule
