module top;
  int x, y, c;
  initial begin
    c = 1;
    if (c) begin randsequence(main) main : { x = 1; }; endsequence end
    y = 2;
  end
endmodule
