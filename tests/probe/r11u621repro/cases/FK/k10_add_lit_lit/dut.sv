module top();
  function integer f(input integer x);
    f = 2 + 3;
  endfunction
  localparam P = f(3);
endmodule
