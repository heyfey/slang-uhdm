module top;
  int q, w;
  initial fork : nf
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
    w = 2;
  join : nf
endmodule
