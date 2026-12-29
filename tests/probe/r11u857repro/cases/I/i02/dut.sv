module top(s, c);
  input c;
  output s;
  reg s = 1'b0;
  always @(posedge c) s <= ~s;
endmodule
