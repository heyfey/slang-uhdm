module top();
  function integer f(input integer x);
    integer t; t = 4'bz01; f = t;
  endfunction
  localparam P = f(3);
endmodule
