module top();
  function integer f(input integer x);
    return {2{x[3:0]}};
  endfunction
  localparam P = f(3);
endmodule
