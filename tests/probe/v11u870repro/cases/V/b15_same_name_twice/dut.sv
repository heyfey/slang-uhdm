module top;
  int q, w;
  initial begin
    randsequence(go) go : { q = 4; }; endsequence
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
  end
endmodule
