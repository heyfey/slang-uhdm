package pk;
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction
endpackage
module top();
  import pk::*;
  localparam P = g(3);
endmodule
