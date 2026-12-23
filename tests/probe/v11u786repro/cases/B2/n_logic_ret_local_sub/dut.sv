module m(output logic [31:0] o);
  function automatic logic [31:0] f(int a);
    int nn; int k; k = 2; nn = 6; nn -= k; return nn;
  endfunction
  assign o = f(3);
endmodule
