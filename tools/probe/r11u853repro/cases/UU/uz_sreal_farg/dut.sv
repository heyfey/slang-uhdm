module top;
  function automatic int f(shortreal x);
    return 1;
  endfunction
  int y;
  initial y = f('z);
endmodule
