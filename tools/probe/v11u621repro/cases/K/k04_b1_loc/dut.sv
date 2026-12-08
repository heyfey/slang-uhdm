module top();
  function integer f(input integer x);
    integer t; t = 1'b1; f = t;
  endfunction
  localparam P = f(3);
endmodule
