module top(output int o);
  assign o = get();
  function automatic int get();
    int a [1:0] = '{6, 7};
    return a[1];
  endfunction
endmodule
