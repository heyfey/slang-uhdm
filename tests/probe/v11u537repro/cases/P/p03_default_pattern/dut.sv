module top(output int o);
  assign o = get();
  function automatic int get();
    int a [2] = '{default: 5};
    return a[1];
  endfunction
endmodule
