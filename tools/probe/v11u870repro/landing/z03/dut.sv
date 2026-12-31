module top;
  int x, y;
  initial begin
    fork
      x = 1;
      randsequence (s)
        s : { y = 3; } ;
      endsequence
    join
  end
endmodule
