module top(output byte o);
  function automatic byte f(byte a, byte b); return a + b; endfunction
  assign o = f(1, 3);
endmodule
