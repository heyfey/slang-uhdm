module top;
  int q, w;
  initial begin
    w = 1;
    randsequence(second) first : { q = 1; }; second : { w = 9; }; endsequence
    w = 2;
  end
endmodule
