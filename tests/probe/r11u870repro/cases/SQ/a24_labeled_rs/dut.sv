module top;
  int x, y, z;
  initial begin
    z = 0;
    lbl: randsequence(main) main : { x = 1; }; endsequence
    y = 2;
  end
endmodule
