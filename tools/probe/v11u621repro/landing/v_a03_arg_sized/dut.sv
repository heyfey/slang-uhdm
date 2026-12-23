module top();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction localparam P = g(8'd3);
endmodule
