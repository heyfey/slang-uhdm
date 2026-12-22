module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn *= a; return nn;
  endfunction
  assign o = 0 ? 5 : f(3);
endmodule
