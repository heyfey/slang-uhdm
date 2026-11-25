module top #(parameter int I = 1) (output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{20, 21};
    return a[I];
  endfunction
endmodule
