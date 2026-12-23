module top();
  function integer f(input integer x);
    integer t; t = 2.0; f = t;
  endfunction
  localparam P = f(3);
endmodule
