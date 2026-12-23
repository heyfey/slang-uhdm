package pk;
  function automatic logic [0:0] f(int unsigned n);
    automatic logic [0:0] r;
    r = 0;
    for (int unsigned i = 0; i < 1; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module mid #(parameter logic P = '0) (output logic o);
  assign o = P;
endmodule
module top (output logic o);
  localparam logic X = pk::f(1);
  mid #(.P(X)) m (.o);
endmodule
