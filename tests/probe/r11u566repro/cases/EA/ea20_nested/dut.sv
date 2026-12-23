module top;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  int r;
  initial $display(, f(, 2));
endmodule
