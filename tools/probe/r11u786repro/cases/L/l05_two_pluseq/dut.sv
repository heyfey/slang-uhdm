// pass 786 grid L: two `+=` of literals, the second last
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = a; nn += 1; nn += 2; return nn;
  endfunction
  assign o = f(3);
endmodule
