module top();
  function integer f(input integer x);
    integer t; t = x * 1000000000; f = t;
  endfunction
  localparam P = f(3);
endmodule
