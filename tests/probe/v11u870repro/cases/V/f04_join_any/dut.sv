module top;
  int q, w;
  initial fork
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
  join_any
endmodule
