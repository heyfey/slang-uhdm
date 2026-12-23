module top(output longint o);
  function automatic longint f(longint a, longint b); return a - b; endfunction
  assign o = f(5, 3);
endmodule
