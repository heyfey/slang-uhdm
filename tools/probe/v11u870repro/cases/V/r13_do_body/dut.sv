module top;
  int q, w;
  initial begin
    do randsequence(go) go : { q = 4; }; endsequence while (w < 2);
    w = 5;
  end
endmodule
