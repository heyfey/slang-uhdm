// pass 786 grid L: l01 with `|=`
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = a; nn |= 4; return nn;
  endfunction
  assign o = f(3);
endmodule
