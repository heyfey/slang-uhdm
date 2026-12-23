package pk;
  function automatic logic [63:0] f(int unsigned n);
    automatic logic [63:0] r;
    r = 0;
    for (int unsigned i = 0; i < 64; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module mid #(parameter logic [63:0] P = '0) (output logic [63:0] o);
  assign o = P;
endmodule
module top (output logic [63:0] o);
  localparam logic [63:0] X = pk::f(62);
  mid #(.P(X)) m (.o);
endmodule
