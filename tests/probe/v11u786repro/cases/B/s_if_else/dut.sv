module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; if (a > 5) nn += 2; else nn -= 1; return nn;
  endfunction
  assign o = f(3);
endmodule
