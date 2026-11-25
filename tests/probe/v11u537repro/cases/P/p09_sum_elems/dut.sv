module top(output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{2, 3};
    return a[0] + a[1];
  endfunction
endmodule
