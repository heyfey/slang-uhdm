module top();
  function integer d(input integer x = 3); int t; t = x - 9; d = t * 2; endfunction localparam P = d();
endmodule
