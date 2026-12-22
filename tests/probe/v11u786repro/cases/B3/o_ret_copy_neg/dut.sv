module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; int r; nn = 1; nn -= 3; r = nn; return r;
  endfunction
  assign o = f(3);
endmodule
