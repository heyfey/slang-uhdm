// pass 786 grid L: `+=` of a literal in a loop body
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = a; for (int i = 0; i < 3; i++) nn += 2; return nn;
  endfunction
  assign o = f(3);
endmodule
