module top;
  int q, w;
  initial begin
    fork
      w = 1;
      randsequence(go) go : { q = 4; }; endsequence
    join
    w = 4;
  end
endmodule
