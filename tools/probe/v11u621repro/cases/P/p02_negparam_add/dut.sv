module top#(parameter W = -4)();
  function integer f(input integer x);
    f = W + 0;
  endfunction
  localparam P = f(3);
endmodule
