module child();
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction
  localparam P = g(3);
endmodule
module mid(); child u(); endmodule
module top(); mid a(); mid b(); endmodule
