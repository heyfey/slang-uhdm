module top #(parameter int N = 3)(output int o, output int p);
  function automatic int fm();
    int la [N-1:0];
    la[0] = 1;
    return la[0];
  endfunction
  int ma [N-1:0];
  assign ma[0] = 2;
  assign p = ma[0];
  assign o = fm();
endmodule
