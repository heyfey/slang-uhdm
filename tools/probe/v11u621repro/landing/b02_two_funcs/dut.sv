module top();
  function integer f(input integer x); int t; t = x * 7; f = t & 3; endfunction function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction localparam P = f(3); localparam Q = g(3);
endmodule
