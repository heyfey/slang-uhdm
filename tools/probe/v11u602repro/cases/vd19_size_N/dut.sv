module top #(parameter int N = 3)(output int o);
  function automatic int fz();
    int la [N+1];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fz();
endmodule
