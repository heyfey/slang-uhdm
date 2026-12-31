module sub;
  int q, w;
  initial fork
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
  join
endmodule
module top;
  sub u1();
  sub u2();
endmodule
