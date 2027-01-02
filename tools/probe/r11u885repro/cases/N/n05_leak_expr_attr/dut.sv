module top(input clk, input d, input b, output q, output y);
  assign y = ! (* src = "x" *) b;
  reg r = 1'd0;
  always @(posedge clk) r <= d;
  assign q = r;
endmodule
