module top;
  int q, w;
  bit c;
  initial begin
    @(posedge c) randsequence(go) go : { q = 4; }; endsequence
    w = 5;
  end
endmodule
