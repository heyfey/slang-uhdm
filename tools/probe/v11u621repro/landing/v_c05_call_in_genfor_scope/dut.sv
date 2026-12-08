module top();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction
  for (genvar i = 0; i < 2; i++) begin : gb
    localparam P = g(i * 20);
  end
endmodule
