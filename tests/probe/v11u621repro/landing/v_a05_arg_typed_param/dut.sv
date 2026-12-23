module top();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction parameter int A = 3; localparam P = g(A);
endmodule
