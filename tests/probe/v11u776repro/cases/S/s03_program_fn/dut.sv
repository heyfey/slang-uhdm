program prg;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x); return f(x); endfunction
  int r; initial r = c(1);
endprogram
module top; prg pp(); endmodule
