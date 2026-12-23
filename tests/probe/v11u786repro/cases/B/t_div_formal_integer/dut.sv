module m(output logic [31:0] o);
  function automatic integer f(integer a);
    integer nn; nn = 6; nn /= a; return nn;
  endfunction
  assign o = f(2);
endmodule
