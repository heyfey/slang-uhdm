package pk;
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction
  localparam P = g(3);
endpackage
module top();
  localparam Q = pk::P;
endmodule
