module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    integer t; t = {2{x[1:0]}}; f = t;
  endfunction
  localparam P = f(3);
endmodule
