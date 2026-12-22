// pass 786 grid L: l01 with `+=` of the formal (a name, not a literal)
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 1; nn += a; return nn;
  endfunction
  assign o = f(3);
endmodule
