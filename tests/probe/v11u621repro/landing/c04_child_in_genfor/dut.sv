module child #(parameter A = 3)();
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction
  localparam P = g(A);
endmodule
module top(); for (genvar i = 0; i < 2; i++) begin : gb child #(.A(i * 20)) u(); end endmodule
