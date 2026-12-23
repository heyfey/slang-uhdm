module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    for (int i = 0; i < 8; i++) if (i == x) return i * 2; return 0;
  endfunction
  localparam P = f(3);
endmodule
