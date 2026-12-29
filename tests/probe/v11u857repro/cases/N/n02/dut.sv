module top(q, c);
  input c;
  output signed [3:0] q;
  reg signed [3:0] q = 4'sd3;
  always @(posedge c) q <= q + 4'sd1;
endmodule
