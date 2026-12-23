module m(output logic [31:0] o);
  function automatic int g(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  function automatic int f(int a);
    int r; r = g(a); return r;
  endfunction
  assign o = f(3);
endmodule
