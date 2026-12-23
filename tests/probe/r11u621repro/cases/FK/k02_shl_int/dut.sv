module top();
  function integer f(input integer x);
    int t; t = x * 7; f = t << 1;
  endfunction
  localparam P = f(3);
endmodule
