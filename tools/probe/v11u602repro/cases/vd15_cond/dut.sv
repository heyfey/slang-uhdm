module top #(parameter int N = 3)(output int o);
  function automatic int fq();
    int la [(N > 1 ? N : 1) - 1:0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fq();
endmodule
