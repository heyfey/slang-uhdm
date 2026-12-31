module sub;
  int q, w;
  initial begin
    randsequence(go) go : { q = 4; }; endsequence
    w = 2;
  end
endmodule
module top;
  sub u1();
  sub u2();
endmodule
