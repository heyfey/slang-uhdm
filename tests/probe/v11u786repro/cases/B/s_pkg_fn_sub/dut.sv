package pk;
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
endpackage
module m(output logic [31:0] o);
  assign o = pk::f(3);
endmodule
