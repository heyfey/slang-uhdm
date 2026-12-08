module top();
  function integer f(input integer x);
    f = x * 1000000000;
  endfunction
  localparam P = f(3);
endmodule
