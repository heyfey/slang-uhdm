module top(output int o1, output int o2);
  assign o1 = get('{1, 2});
  assign o2 = get('{3, 4});
  function automatic int get(int a [2]);
    return a[0];
  endfunction
endmodule
