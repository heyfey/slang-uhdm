module top();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction
  if (1) begin : gb
    localparam P = g(3);
  end
endmodule
