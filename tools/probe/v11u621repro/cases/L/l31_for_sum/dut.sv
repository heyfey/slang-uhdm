module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    integer t; t = 0; for (int i = 0; i < x; i++) t = t + i; f = t;
  endfunction
  localparam P = f(3);
endmodule
