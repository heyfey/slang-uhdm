module top;
  function automatic int f(realtime x);
    return 1;
  endfunction
  int y;
  initial y = f('x);
endmodule
