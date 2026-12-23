module top(output int o);
  assign o = get_a1();
  function automatic int get_a1();
    int a [2] = '{0, 1};
    int r;
    r = a[1];
    return r;
  endfunction
endmodule
