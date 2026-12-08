module top();
  function integer f(input integer x);
    integer t; t = x * -3; f = t;
  endfunction
  localparam P = f(3);
endmodule
