// pass 786 grid L: `+=` of a sized based literal
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = a; nn += 8'h1; return nn;
  endfunction
  assign o = f(3);
endmodule
