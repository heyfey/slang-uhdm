// pass 786 grid L: the folded value of a local last written by `+=` of a literal
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = a; nn += 1; return nn;
  endfunction
  assign o = f(3);
endmodule
