module top();
  function integer f(input integer x);
    f = 64'd5000000000;
  endfunction
  localparam P = f(3);
endmodule
