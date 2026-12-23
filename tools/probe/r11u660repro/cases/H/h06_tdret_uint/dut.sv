module top(output int o);
  typedef int myint_t;
  function automatic myint_t f(int a, int b); return a + b; endfunction
  assign o = f(5, 3);
endmodule
