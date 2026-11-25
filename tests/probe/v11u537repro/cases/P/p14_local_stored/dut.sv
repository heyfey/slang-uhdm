module top(output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{4, 6};
    int r;
    r = a[1];
    return r;
  endfunction
endmodule
