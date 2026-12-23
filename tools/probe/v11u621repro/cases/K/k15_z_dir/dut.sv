module top();
  function integer f(input integer x);
    f = 4'bz01;
  endfunction
  localparam P = f(3);
endmodule
