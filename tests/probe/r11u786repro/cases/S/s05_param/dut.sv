// pass 786 grid S: s01 with a module parameter actual
module m #(parameter bit [63:0] P = 64'h4) (output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(P);
endmodule
