module t(input clk);
  reg [10:0] in;
  wire signed [7:0] f;
  assign f = $signed(in[10:3]);
endmodule
