module top(output int o);
  function automatic int get();
    int a [2] = '{0, 13};
    return a[1];
  endfunction
  localparam int L = get();
  assign o = L;
endmodule
