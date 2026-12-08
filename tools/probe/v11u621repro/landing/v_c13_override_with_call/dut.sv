module child #(parameter A = 3)();
  localparam P = A;
endmodule
module top();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction
  child #(.A(g(3))) u();
endmodule
