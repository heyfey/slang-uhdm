package pk;
  function automatic logic [69:0] f(int unsigned n);
    automatic logic [69:0] r;
    r = 0;
    for (int unsigned i = 0; i < 70; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module mid #(parameter logic [69:0] P = '0) (output logic [69:0] o);
  assign o = P;
endmodule
module top (output logic [69:0] o);
  localparam logic [69:0] X = pk::f(3);
  mid #(.P(X)) m (.o);
endmodule
