module top;
  int q, w;
  initial begin
    w = 1;
    randsequence(go) go : { int t = 3; q = t; }; endsequence
    w = 2;
  end
endmodule
