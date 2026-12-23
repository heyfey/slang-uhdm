module m(output logic [31:0] o);
  localparam bit C = 1;
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  assign o = C ? f(3) : 32'd0;
endmodule
