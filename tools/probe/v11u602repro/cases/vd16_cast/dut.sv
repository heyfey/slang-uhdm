module top #(parameter int N = 3)(output int o);
  function automatic int fk();
    int la [int'(N):0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fk();
endmodule
