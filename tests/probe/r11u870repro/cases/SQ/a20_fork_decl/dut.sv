module top;
  int x, y, z;
  initial fork
    int k = 5;
    z = k;
    randsequence(main) main : { x = 1; }; endsequence
    y = 2;
  join
endmodule
