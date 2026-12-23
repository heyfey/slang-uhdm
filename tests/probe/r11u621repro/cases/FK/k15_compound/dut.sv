module top();
  function integer f(input integer x);
    int t; t = 1; t += x; f = t;
  endfunction
  localparam P = f(3);
endmodule
