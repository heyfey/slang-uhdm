module top();
  function integer f(input integer x);
    int t; t = x + 1; f = t;
  endfunction
  localparam P = f(3);
endmodule
