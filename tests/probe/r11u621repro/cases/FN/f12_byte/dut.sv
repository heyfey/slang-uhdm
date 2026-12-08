module top();
  function byte f(input int x); f = x * 7; endfunction
  localparam P = f(1);
endmodule
