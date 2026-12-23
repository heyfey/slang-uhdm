module top(output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{0, 1};
    a[1] = 7;
    return a[1];
  endfunction
endmodule
