module top(s, c);
  input c;
  output reg [1:0] s = 2'b11;
  always @(posedge c) s <= s + 2'd1;
endmodule
