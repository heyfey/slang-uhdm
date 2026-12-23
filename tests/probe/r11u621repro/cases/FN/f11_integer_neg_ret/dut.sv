module top();
  function integer f(input integer x); return -x; endfunction
  localparam P = f(7);
endmodule
