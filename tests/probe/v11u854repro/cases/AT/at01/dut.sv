module top(input clk, input i, output q);
generate
  (* keep *) reg a;
  always @(posedge clk) a <= i;
  assign q = a;
endgenerate
endmodule
