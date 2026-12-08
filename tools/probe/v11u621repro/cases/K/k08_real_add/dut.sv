module top();
  function integer f(input integer x);
    f = 2.0 + 1;
  endfunction
  localparam P = f(3);
endmodule
