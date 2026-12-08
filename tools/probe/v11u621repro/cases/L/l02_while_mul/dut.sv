module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    integer i; i = 0; while (i < x) i = i + 2 * 1; f = i;
  endfunction
  localparam P = f(3);
endmodule
