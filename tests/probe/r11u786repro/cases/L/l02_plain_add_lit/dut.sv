// pass 786 grid L: l01 with `nn = nn + 1` (not a compound assignment)
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = a; nn = nn + 1; return nn;
  endfunction
  assign o = f(3);
endmodule
