module top(input clk, input i, output q);
generate
  (* keep = 1, mark *) reg a;
  always @(posedge clk) a <= i;
  assign q = a;
endgenerate
endmodule
