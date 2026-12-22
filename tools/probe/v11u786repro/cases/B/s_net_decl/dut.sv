module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  wire [31:0] w = f(3);
  assign o = w;
endmodule
