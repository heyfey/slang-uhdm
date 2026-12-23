module top(output int o);
  assign o = f(0);
  function automatic int f(int c);
    return c ? 5 : 6;
  endfunction
endmodule
