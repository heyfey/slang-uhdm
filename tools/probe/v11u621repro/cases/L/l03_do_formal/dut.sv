module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    integer r; r = x; do r = r - 1; while (r > 1); f = r;
  endfunction
  localparam P = f(3);
endmodule
