module top(output int o);
  function automatic int get_a1();
    int a [2] = '{0, 7};
    return a[1];
  endfunction
  localparam int P = get_a1();
  assign o = P;
endmodule
