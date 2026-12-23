package pk;
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction
endpackage
module top();
  import pk::*;
  localparam P = g(3);
endmodule
