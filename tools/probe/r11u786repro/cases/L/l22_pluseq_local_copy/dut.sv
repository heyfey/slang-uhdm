// pass 786 grid L: `+=` of a local holding a literal
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn, k; k = 5; nn = a; nn += k; return nn;
  endfunction
  assign o = f(3);
endmodule
