module top();
  function f(input int x); f = x[0]; endfunction
  localparam P = f(1);
endmodule
