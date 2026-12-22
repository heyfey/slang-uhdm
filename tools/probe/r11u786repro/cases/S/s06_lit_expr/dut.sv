// pass 786 grid S: s01 with an expression of literals as the actual
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(64'h2 + 64'h2);
endmodule
