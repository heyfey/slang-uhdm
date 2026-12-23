module top();
  function integer f(input integer x);
    integer t; t = -'d1; f = t;
  endfunction
  localparam P = f(3);
endmodule
