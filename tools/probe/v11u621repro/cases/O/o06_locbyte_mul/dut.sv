module top();
  function integer f(input integer x);
    byte t; t = x * 100; f = t;
  endfunction
  localparam P = f(3);
endmodule
