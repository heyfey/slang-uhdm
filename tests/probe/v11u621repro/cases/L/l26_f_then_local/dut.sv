module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    integer t; t = x - 1; f = t; f = f + 1;
  endfunction
  localparam P = f(3);
endmodule
