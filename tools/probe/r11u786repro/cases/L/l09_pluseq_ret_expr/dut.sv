// pass 786 grid L: l01 with the return an expression `nn + 0`
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = a; nn += 1; return nn + 0;
  endfunction
  assign o = f(3);
endmodule
