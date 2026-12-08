module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    f = $signed(x) + 1;
  endfunction
  localparam P = f(3);
endmodule
