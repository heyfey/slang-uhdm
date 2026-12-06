module top #(parameter int N = 3)(output int o);
  function automatic int fx();
    int la [$bits(logic [1:0]):0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fx();
endmodule
