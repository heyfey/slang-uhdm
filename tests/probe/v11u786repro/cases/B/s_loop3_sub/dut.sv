module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; for (int i = 0; i < 3; i++) nn -= 1; return nn;
  endfunction
  assign o = f(3);
endmodule
