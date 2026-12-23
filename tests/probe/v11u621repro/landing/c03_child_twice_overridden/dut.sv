module child #(parameter A = 3)();
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction
  localparam P = g(A);
endmodule
module top(); child #(.A(3)) u1(); child #(.A(20)) u2(); endmodule
