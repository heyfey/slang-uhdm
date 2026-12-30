module top;
  function automatic int f(int a); return a + 1; endfunction
  int a;
  initial $my_t(f(a), $my_f(a));
endmodule
