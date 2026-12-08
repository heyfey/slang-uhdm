module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    integer r; r = 2 * 1; repeat (x) r = r * 2; f = r;
  endfunction
  localparam P = f(3);
endmodule
