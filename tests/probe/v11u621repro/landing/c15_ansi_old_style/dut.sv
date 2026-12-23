module top();
  function integer g; input integer x; integer t; begin t = x - 9; g = t * 2; end endfunction
  localparam P = g(3);
endmodule
