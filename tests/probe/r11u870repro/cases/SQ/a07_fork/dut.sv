module top;
  int x, y, z;
  initial fork
    z = 0;
    randsequence(main) main : { x = 1; }; endsequence
    y = 2;
  join
endmodule
