module top;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  int r, q;
  initial begin
    r = f(
          ,
          5
         );
    q = f(  // lead
      , 9);
    $display(
      ,
      r,
      ,
      q);
  end
endmodule
