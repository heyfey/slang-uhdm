module top();
  function integer f(input integer x);
    return 0 || 1;
  endfunction
  localparam P = f(3);
endmodule
