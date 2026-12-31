module top;
  int q, w;
  initial begin
    while (w < 2) randsequence(go) go : { q = 4; }; endsequence
    w = 5;
  end
endmodule
