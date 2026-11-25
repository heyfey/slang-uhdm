module top(output int o);
  assign o = get_a2();
  function automatic int get_a2();
    int a [3] = '{1, 2, 3};
    return a[2];
  endfunction
endmodule
