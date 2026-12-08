module top();
  function integer f(input integer x); return x * 7; endfunction
  localparam P = f(3);
endmodule
