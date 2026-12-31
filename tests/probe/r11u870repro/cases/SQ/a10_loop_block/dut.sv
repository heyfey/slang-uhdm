module top;
  int x, y;
  initial begin
    for (int i = 0; i < 2; i++) begin
      randsequence(main) main : { x = 1; }; endsequence
      y = i;
    end
  end
endmodule
