module top(output int o);
  function automatic int f();
    int r;
    r = 7;
    return r;
  endfunction
  assign o = f();
endmodule
