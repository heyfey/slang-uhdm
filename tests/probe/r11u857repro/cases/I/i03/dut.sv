module top(z, c);
  input c;
  output [1:0] z;
  reg [1:0] s = 2'b11;
  always @(posedge c) s <= s + 2'd1;
  assign z = s;
endmodule
