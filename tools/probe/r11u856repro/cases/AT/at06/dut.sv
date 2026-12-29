module top(input clk, input i, output q);
generate
  (* keep *) integer a;
  always @(posedge clk) a <= i;
  assign q = a[0];
endgenerate
endmodule
