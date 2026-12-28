module top;
  function automatic int f(real x);
    return 1;
  endfunction
  int y;
  initial y = f('1);
endmodule
