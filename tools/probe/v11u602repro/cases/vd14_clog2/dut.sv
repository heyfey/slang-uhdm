module top #(parameter int N = 8)(output int o);
  function automatic int fc();
    int la [$clog2(N):0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fc();
endmodule
