// pass 786 grid S: s05 with an untyped parameter whose value is a sized literal
module m #(parameter P = 64'h4) (output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(P);
endmodule
