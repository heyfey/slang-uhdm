module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn += a; nn += a; return nn;
  endfunction
  assign o = f(2);
endmodule
