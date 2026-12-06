module top #(parameter int N = 1)(output int o);
  function automatic int fn();
    int la [N:-N];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fn();
endmodule
