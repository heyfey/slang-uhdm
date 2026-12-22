module m(output logic [31:0] o);
  function automatic integer f(int a);
    integer nn; nn = 6; nn *= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
