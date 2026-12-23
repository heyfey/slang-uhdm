module c #(parameter W = 1) ();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  localparam P = f(W);
endmodule
module m();
  c #(.W(4)) u();
endmodule
module top();
  m a();
  m b();
endmodule
