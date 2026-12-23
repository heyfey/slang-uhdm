module top();
  function integer g; input integer x; integer t; begin t = x * 7; g = t; end endfunction
  localparam P = g(3);
endmodule
