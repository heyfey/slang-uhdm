module top;
  int q, w;
  initial fork
    w = 1;
    lb: randsequence(go) go : { q = 4; }; endsequence
    w = 2;
  join
endmodule
