// pass 786 grid S: s22 with an int parameter actual
module m #(parameter int P = 4) (output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(P);
endmodule
