module sub(s, c);
  input c;
  output [1:0] s;
  reg [1:0] s = 2'b11;
  always @(posedge c) s <= s + 2'd1;
endmodule
module top(input c, output [1:0] s1, s2);
  sub u1(s1, c);
  sub u2(s2, c);
endmodule
