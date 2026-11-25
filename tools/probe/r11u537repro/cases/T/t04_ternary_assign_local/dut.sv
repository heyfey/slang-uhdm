module top(output int o);
  assign o = f(1);
  function automatic int f(int c);
    int r;
    r = (c == 1) ? 3 : 4;
    return r;
  endfunction
endmodule
