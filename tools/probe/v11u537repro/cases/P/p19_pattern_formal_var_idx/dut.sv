module top(output int o);
  assign o = get('{7, 8, 9}, 2);
  function automatic int get(int a [3], int i);
    return a[i];
  endfunction
endmodule
