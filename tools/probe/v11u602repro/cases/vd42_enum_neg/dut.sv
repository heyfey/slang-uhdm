module top #(parameter int N = 3)(output int o);
  typedef enum {EA, EB} e_t;
  function automatic int fx();
    int la [1:-EB];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fx();
endmodule
