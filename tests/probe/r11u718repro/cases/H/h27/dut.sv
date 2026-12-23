package pk;
  function automatic logic [31:0] f(int unsigned n);
    automatic logic [31:0] r;
    r = 0;
    for (int unsigned i = 0; i < 32; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module mid #(parameter logic [31:0] P = '0) (output logic [31:0] o);
  assign o = P;
endmodule
module top (output logic [31:0] o);
  localparam logic [31:0] X = pk::f(32);
  mid #(.P(X)) m (.o);
endmodule
