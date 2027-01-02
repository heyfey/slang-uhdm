module top(input clk, input d, output q);
  (* dont_touch = "true" *) reg r;
  always @(posedge clk) r <= d;
  assign q = r;
endmodule
