module top;
  int q, w;
  initial fork
    fork
      w = 1;
      q = 2;
    join
    randsequence(go) go : { q = 4; }; endsequence
  join
endmodule
