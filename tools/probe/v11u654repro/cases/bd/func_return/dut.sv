module top;
  typedef enum {A0, A1, A2} k_t;
  typedef k_t pair_t[2];
  function automatic pair_t f();
    return '{A2, A1};
  endfunction
endmodule
