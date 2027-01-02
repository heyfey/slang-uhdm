module top(input clk, input d, output q);
  (* async_reg = "true", dont_touch = "true" *) reg r = 1'd0;
  always @(posedge clk) r <= d;
  assign q = r;
endmodule
