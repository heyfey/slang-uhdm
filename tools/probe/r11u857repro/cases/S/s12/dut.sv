module top(c);
  input c;
  logic signed [7:0] m [3:0];
  always @(posedge c) m[0] <= m[1];
endmodule
