module top #(parameter int K = 3) (output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{K, 1};
    return a[0];
  endfunction
endmodule
