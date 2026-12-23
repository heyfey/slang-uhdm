module top(output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{-3, 2};
    return a[0];
  endfunction
endmodule
