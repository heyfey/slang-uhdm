module top #(parameter W = 3) ();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  localparam P = f(W);
endmodule
