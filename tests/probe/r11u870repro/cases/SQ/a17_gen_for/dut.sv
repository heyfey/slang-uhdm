module top;
  int x, y;
  for (genvar g = 0; g < 3; g++) begin : gb
    initial begin
      randsequence(main) main : { x = 'h1; }; endsequence
      y = g;
    end
  end
endmodule
