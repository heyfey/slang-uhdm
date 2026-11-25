module top(output int o);
  assign o = get_a1();
  function automatic int get_a1();
    int a [2];
    a = '{3, 4};
    return a[1];
  endfunction
endmodule
