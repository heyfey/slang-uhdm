module top;
  int q, w;
  int a[3];
  initial begin
    foreach (a[i]) randsequence(go) go : { q = 4; }; endsequence
    w = 5;
  end
endmodule
