module top;
  int x, y;
  initial begin
    begin
      randsequence(main) main : { x = 1; }; endsequence
      x = 2;
    end
    y = 2;
  end
endmodule
