package pk;
  function automatic logic [7:0] f(int unsigned n);
    automatic logic [7:0] r;
    r = 0;
    for (int unsigned i = 0; i < 8; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module mid #(parameter logic [7:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o);
  localparam logic [7:0] X = pk::f(0);
  mid #(.P(X)) m (.o);
endmodule
