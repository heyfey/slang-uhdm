module top;
  int x, y, z;
  initial fork
    z = 0;
    begin
      randsequence(main) main : { x = 1; }; endsequence
      y = 2;
    end
  join
endmodule
