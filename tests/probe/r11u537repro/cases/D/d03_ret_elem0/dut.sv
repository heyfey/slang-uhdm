module top(output int o);
  assign o = get_a0();
  function automatic int get_a0();
    int a [2] = '{5, 6};
    return a[0];
  endfunction
endmodule
