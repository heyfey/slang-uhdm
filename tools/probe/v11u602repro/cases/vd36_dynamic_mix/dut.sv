module top #(parameter int N = 3)(output int o);
  function automatic int fy();
    int la [N-1:0][];
    la[0] = new[2];
    la[0][0] = 1;
    return la[0][0];
  endfunction
  assign o = fy();
endmodule
