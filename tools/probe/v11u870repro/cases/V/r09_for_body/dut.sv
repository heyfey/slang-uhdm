module top;
  int q, w;
  initial begin
    for (int i = 0; i < 2; i++) randsequence(go) go : { q = 4; }; endsequence
    w = 5;
  end
endmodule
