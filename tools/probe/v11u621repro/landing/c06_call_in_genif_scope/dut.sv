module top();
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction
  if (1) begin : gb
    localparam P = g(3);
  end
endmodule
