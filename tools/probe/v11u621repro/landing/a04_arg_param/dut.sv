module top();
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction parameter A = 3; localparam P = g(A);
endmodule
