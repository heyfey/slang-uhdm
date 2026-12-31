module top;
  int q, w;
  initial begin
    w = 1;
    forever randsequence(go) go : { q = 4; }; endsequence
  end
endmodule
