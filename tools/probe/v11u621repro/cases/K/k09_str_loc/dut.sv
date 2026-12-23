module top();
  function integer f(input integer x);
    integer t; t = "a"; f = t;
  endfunction
  localparam P = f(3);
endmodule
