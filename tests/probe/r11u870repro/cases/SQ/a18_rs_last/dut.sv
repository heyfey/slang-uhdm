module top;
  int x, y;
  initial begin
    y = 2;
    randsequence(main) main : first second; first : { x = 1; }; second : { x = 2; }; endsequence
  end
endmodule
