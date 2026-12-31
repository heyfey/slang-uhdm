module top;
  int q, w;
  initial begin : nb
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
    w = 2;
  end : nb
endmodule
