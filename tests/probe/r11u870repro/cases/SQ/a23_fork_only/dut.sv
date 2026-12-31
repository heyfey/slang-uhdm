module top;
  int x, y;
  initial begin
    fork
      randsequence(main) main : { x = 1; }; endsequence
    join
    y = 2;
  end
endmodule
