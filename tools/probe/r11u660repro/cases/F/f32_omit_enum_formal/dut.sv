typedef enum logic [1:0] {A, B, C} e_t;
module top(output int o);
  function automatic int f(int a, e_t b = B); return a + int'(b); endfunction
  assign o = f(1);
endmodule
