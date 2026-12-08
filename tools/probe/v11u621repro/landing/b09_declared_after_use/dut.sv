module top();
  localparam P = g(3); function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction
endmodule
