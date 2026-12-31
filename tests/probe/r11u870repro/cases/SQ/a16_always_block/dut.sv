module top;
  int x, y, z;
  always @(z) begin
    randsequence(main) main : { x = 1; }; endsequence
    y = 2;
  end
endmodule
