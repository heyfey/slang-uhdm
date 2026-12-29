module top(s, c);
  parameter P = 2'b10;
  input c;
  output [1:0] s;
  reg [1:0] s = P;
  always @(posedge c) s <= s + 2'd1;
endmodule
