module top;
  int x, y, z;
  initial fork : nf
    z = 0;
    randsequence(main) main : { x = 1; }; endsequence
    y = 2;
  join_any
endmodule
