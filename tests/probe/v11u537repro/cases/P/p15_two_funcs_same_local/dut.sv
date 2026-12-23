module top(output int o1, output byte o2);
  assign o1 = f1();
  assign o2 = f2();
  function automatic int f1();
    int a [2] = '{1, 2};
    return a[1];
  endfunction
  function automatic byte f2();
    byte a [2] = '{3, 4};
    return a[0];
  endfunction
endmodule
