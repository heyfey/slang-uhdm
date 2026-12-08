module top();
  function integer f(input integer x);
    return (x > 1) ? 5 : 6;
  endfunction
  localparam P = f(3);
endmodule
