module top();
  function int unsigned f(input int x); f = x * 7; endfunction
  localparam P = f(1);
endmodule
