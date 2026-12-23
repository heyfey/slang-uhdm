module top(output int o);
  typedef enum {EA, EB, EC} e_t;
  function automatic int fe();
    int la [EC:0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fe();
endmodule
