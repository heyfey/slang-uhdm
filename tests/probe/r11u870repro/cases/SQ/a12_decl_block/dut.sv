module top;
  int x, y;
  initial begin
    int k = 5;
    randsequence(main) main : { x = k; }; endsequence
    y = 2;
  end
endmodule
