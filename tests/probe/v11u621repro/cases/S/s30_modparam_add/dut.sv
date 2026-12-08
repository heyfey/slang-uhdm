module top #(parameter W = 4) ();
  function integer f(input integer x);
    integer t; t = W - 1; f = t + 0;
  endfunction
  localparam P = f(3);
endmodule
