module top();
  function integer f(input integer x);
    integer t; t = 'x; f = t;
  endfunction
  localparam P = f(3);
endmodule
