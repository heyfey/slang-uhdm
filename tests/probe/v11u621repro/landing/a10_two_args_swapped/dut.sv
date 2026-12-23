module top();
  function integer h(input integer x, input integer y); int t; t = x - y; h = t * 2; endfunction localparam P = h(9, 3);
endmodule
