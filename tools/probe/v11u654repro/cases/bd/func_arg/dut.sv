module top;
  typedef enum {A0, A1, A2} k_t;
  typedef k_t pair_t[2];
  function automatic int f(pair_t a);
    return a[0];
  endfunction
  int r;
  initial r = f('{A2, A1});
endmodule
