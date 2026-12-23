module top(output int o);
  assign o = get(1);
  function automatic int get(int i);
    int a [2] = '{4, 5};
    return a[i];
  endfunction
endmodule
