module top;
  int q, w;
  initial begin
    #1 randsequence(go) go : { q = 4; }; endsequence
    w = 5;
  end
endmodule
