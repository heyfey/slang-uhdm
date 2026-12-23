module top #(parameter int N = 3)(output int o);
  function automatic int fw(int x); return x; endfunction
  function automatic int fx();
    int la [fw(1):0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fx();
endmodule
