module top;
  int q, w;
  initial fork
    typedef int T;
    T k = 3;
    w = k;
    randsequence(go) go : { q = 4; }; endsequence
  join_none
endmodule
