// pass 786 grid S: two formals, a literal actual for the selected one and a parameter for the other
module m #(parameter int P = 3) (output logic [31:0] o);
  function automatic int f(bit [63:0] a, int b);
    int nn; nn = b; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(64'h4, P);
endmodule
