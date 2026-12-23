package pk;
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction
endpackage
module top();
  localparam P = pk::g(3);
endmodule
