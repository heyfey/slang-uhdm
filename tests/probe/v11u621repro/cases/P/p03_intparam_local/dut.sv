module top#(parameter int W = 4)();
  function integer f(input integer x);
    integer t; t = W; f = t;
  endfunction
  localparam P = f(3);
endmodule
