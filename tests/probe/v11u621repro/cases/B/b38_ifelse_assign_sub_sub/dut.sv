module top();
  function integer f(input integer x);
    if (x > 1) f = x - 2; else f = x - 1;
  endfunction
  localparam P = f(3);
endmodule
