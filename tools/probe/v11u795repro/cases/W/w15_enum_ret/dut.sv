module top(output int o);
  typedef enum int {A0 = 3, A1 = 4} e_t;
  function automatic int pick(int k);
    if (k > 1) return A1;
    return 5;
  endfunction
  assign o = pick(2);
endmodule
