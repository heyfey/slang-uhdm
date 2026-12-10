module top;
  typedef enum {A0, A1, A2} k_t;
  typedef k_t pair_t[2];
  function automatic int f(pair_t a = '{A2, A1});
    return a[0];
  endfunction
endmodule
