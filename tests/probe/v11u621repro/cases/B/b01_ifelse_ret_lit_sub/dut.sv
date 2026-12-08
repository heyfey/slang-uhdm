module top();
  function integer f(input integer x);
    if (x > 1) return 1; else return x - 1;
  endfunction
  localparam P = f(3);
endmodule
