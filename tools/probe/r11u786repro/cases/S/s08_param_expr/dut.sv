// pass 786 grid S: s05 with an expression of the parameter as the actual
module m #(parameter bit [63:0] P = 64'h4) (output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(P + 64'h1);
endmodule
