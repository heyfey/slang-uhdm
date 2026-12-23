module top();
  function integer f(input integer x);
    integer s; s = 2 * 1; for (int i = 0; i < 31; i++) s = s * 2; f = s;
  endfunction
  localparam P = f(3);
endmodule
