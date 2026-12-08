module top();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction localparam P = g(2000000000);
endmodule
