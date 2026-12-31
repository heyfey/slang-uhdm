module top;
  int q, w;
  initial begin
    w = 1;
    randsequence(top_p) top_p : { randsequence(inner) inner : { q = 7; }; endsequence w = 2; }; endsequence
    w = 3;
  end
endmodule
