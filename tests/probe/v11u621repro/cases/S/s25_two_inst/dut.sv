module c #(parameter W = 1) ();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  localparam P = f(W);
endmodule
module top();
  c #(.W(2)) u1();
  c #(.W(5)) u2();
endmodule
