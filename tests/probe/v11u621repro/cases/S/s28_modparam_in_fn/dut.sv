module top #(parameter W = 4) ();
  function integer f(input integer x);
    integer t; t = W * x; f = t;
  endfunction
  localparam P = f(3);
endmodule
