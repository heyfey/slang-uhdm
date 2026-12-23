module top();
  function integer f(input integer x);
    f = 5_0 + 1;
  endfunction
  localparam P = f(3);
endmodule
