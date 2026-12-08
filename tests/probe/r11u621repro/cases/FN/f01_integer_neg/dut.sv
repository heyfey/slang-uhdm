module top();
  function integer f(input integer x); f = x * 7; endfunction
  localparam P = f(-1);
endmodule
