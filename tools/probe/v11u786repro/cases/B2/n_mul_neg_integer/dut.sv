module m(output logic [31:0] o);
  function automatic integer f(int a);
    integer nn; nn = 3; nn *= a; return nn;
  endfunction
  assign o = f(-2);
endmodule
