module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  assign o = 1 ? f(3) : 0;
endmodule
