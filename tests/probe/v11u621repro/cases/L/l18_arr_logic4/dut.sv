module top();
  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
  function integer f(input integer x);
    logic [3:0] t [0:1]; t[0] = x * 3; f = t[0];
  endfunction
  localparam P = f(3);
endmodule
