module top(input clk, input i, output q);
generate
  (* keep *) reg a = 1'b0;
  always @(posedge clk) a <= i;
  assign q = a;
endgenerate
endmodule
