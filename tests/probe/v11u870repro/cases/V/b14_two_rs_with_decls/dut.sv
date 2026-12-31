module top;
  int q, w;
  initial begin
    int k = 1;
    randsequence(pa) pa : { q = 1; }; endsequence
    w = k;
    randsequence(pb) pb : { q = 2; }; endsequence
  end
endmodule
