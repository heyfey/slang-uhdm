module top();
  localparam P = g(3); function integer g(input integer x); int t; t = x * 7; g = t; endfunction
endmodule
