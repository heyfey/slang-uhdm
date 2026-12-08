module top();
  function integer f(input integer x);
    integer t; t = 64'd5000000000; f = t;
  endfunction
  localparam P = f(3);
endmodule
