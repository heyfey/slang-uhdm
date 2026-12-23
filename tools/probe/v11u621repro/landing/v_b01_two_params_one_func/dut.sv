module top();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction localparam P = g(3); localparam Q = g(20);
endmodule
