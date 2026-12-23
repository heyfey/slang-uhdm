module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  localparam P = f(3) + 1;
endmodule
