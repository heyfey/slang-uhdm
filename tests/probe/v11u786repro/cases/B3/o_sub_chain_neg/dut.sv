module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 1; nn -= 3; nn -= 4; return nn;
  endfunction
  assign o = f(3);
endmodule
