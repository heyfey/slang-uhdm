module top(output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{0, 1};
    a = '{8, 9};
    return a[0];
  endfunction
endmodule
