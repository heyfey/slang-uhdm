module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    f = x * 2; f = f + 1;
  endfunction
  localparam P = f(3);
endmodule
