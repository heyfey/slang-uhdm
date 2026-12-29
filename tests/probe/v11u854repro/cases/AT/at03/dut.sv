module top(input clk, input i, output q);
generate
  (* keep *) reg a, b;
  always @(posedge clk) begin a <= i; b <= a; end
  assign q = b;
endgenerate
endmodule
