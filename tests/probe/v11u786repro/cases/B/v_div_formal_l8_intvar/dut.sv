module m(output logic [31:0] o);
  function automatic int f(logic [7:0] a);
    int nn; nn = 6; nn /= a; return nn;
  endfunction
  assign o = f(8'd2);
endmodule
