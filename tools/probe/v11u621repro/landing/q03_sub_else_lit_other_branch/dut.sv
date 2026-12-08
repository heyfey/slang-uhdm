module top();
  function integer f(input integer x);
    if (x > 1) return x - 2; else return 1;
  endfunction
  localparam P = f(0);
endmodule
