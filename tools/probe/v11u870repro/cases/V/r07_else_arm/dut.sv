module top;
  int q, w;
  initial begin
    if (w == 1) w = 3;
    else randsequence(go) go : { q = 4; }; endsequence
    w = 5;
  end
endmodule
