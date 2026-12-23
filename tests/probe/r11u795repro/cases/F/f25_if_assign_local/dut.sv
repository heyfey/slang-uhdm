module top(output int o);
  function automatic int f(int n);
    int r;
    if (n > 1) r = 7;
    else r = 5;
    return r;
  endfunction
  assign o = f(2);
endmodule
