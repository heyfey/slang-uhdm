module top;
  function automatic int f(int a = 1, int b = 2, int c = 3); return a + b + c; endfunction
  int r;
  initial r = f(, 5, .c(6));
endmodule
