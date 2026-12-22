// pass 786 grid L: `+=` of a conditional over the formal (no select)
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 0; nn += ((a != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(3);
endmodule
