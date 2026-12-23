module top();
  function integer f(input integer x);
    integer t; t = 5000000000; f = t;
  endfunction
  localparam P = f(3);
endmodule
