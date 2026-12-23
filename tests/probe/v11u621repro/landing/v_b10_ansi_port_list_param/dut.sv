module top();
  endmodule
module top2 #(parameter P = 1)(); endmodule
module top3();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction
  localparam P = g(3);
endmodule
