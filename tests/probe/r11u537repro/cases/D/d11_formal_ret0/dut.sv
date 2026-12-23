module top(output int o);
  assign o = get_a0('{4, 1});
  function automatic int get_a0(int a [2]);
    return a[0];
  endfunction
endmodule
