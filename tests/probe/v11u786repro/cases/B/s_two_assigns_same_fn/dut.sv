module m(output logic [31:0] o, p);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  assign o = f(3);
  assign p = f(4);
endmodule
