module top;
  int q, w;
  initial begin
    w = 1;
    randsequence(go) go : rand join a b; a : { q = 1; }; b : { q = 2; }; endsequence
    w = 2;
  end
endmodule
