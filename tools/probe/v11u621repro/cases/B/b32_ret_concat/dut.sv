module top();
  function integer f(input integer x);
    return {x[3:0], x[3:0]};
  endfunction
  localparam P = f(3);
endmodule
