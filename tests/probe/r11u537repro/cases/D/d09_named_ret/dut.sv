module top(output int o);
  assign o = get_a1();
  function automatic int get_a1();
    int a [2] = '{0, 9};
    get_a1 = a[1];
  endfunction
endmodule
