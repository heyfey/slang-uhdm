module m(output logic [31:0] o);
  localparam int P = 2;
  function automatic int f(int a);
    int nn; nn = 6; nn -= P; return nn;
  endfunction
  assign o = f(3);
endmodule
