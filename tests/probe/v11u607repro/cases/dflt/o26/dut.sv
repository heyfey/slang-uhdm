module top(input int i, output int y);
  typedef enum int {A = 1, B = 2} e_t;
  function automatic int g(int p, e_t q = B);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
