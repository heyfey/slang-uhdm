module top(output int o);
  assign o = get();
  function automatic int get();
    int a [2][2] = '{'{0, 1}, '{2, 3}};
    return a[1][0];
  endfunction
endmodule
