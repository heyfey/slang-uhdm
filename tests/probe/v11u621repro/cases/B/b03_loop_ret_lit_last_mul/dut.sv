module top();
  function integer f(input integer x);
    for (int i = 0; i < 8; i++) if (i == x) return 1; return x * 2;
  endfunction
  localparam P = f(3);
endmodule
