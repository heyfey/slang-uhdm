// pass 786 grid L: a `+=` followed by a plain write `nn = nn * 1`
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = a; nn += 1; nn = nn * 1; return nn;
  endfunction
  assign o = f(3);
endmodule
