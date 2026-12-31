module top;
  int x;
  initial begin
    x = 0;
    randsequence (main)
      main : first second ;
      first : { x = x + 1; } ;
      second : { x = x + 2; } ;
    endsequence
  end
endmodule
