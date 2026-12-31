module top;
  int q;
  bit c;
  always @(c) randsequence(go) go : { q = 4; }; endsequence
endmodule
