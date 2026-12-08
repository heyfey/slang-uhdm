module top();
  function integer f(input integer x); int t; t = x * 7; f = t & 3; endfunction localparam P = f(3); logic [P:0] v;
endmodule
