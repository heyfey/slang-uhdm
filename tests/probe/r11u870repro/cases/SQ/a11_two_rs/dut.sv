module top;
  int x, y;
  initial begin
    randsequence(main) main : { x = 1; }; endsequence
    y = 2;
    randsequence(other) other : { x = 3; }; endsequence
  end
endmodule
