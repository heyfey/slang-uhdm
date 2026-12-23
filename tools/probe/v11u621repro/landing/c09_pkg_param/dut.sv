package pk;
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction
  localparam P = g(3);
endpackage
module top();
  localparam Q = pk::P;
endmodule
