module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; begin nn += 2; end return nn;
  endfunction
  assign o = f(3);
endmodule
