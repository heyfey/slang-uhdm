module top(output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{'1, 'd4};
    return a[1];
  endfunction
endmodule
