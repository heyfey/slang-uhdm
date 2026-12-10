module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  typedef enum int {A = 1, B = 2} e_t;
  assign o = f(B, 3);
endmodule
