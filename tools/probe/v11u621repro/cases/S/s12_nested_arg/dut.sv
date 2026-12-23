module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  function integer g(input integer x);
    return -(x | 1);
  endfunction
  localparam P = g(f(3));
endmodule
