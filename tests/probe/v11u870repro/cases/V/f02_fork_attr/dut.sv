module top;
  int q, w;
  initial (* mark *) fork
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
  join
endmodule
