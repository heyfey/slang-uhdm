module top(output int o);
  assign o = f(2);
  function automatic int f(int c);
    f = c == 2 ? 7 : 8;
  endfunction
endmodule
