module c #(parameter [3:0] P = 0) ();
endmodule
module m ();
  function automatic logic [3:0] F(input logic [2:0] d);
    F = 0;
    F[2] = d[0];
  endfunction
  c #(.P(F(3'b101))) uc();
endmodule
module top;
  m u();
endmodule
