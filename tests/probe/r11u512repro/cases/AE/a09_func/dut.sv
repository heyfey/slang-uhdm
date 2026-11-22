module top;
  function automatic int f(int x); int y; y = (x ^= 5); return y; endfunction
  int r; initial r = f(1);
endmodule
