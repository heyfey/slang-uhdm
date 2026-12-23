package pk;
  function automatic logic [3:0] f(int unsigned n);
    automatic logic [3:0] r;
    r = 0;
    for (int unsigned i = 0; i < 4; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module leaf #(parameter logic [3:0] Q = '0) (output logic [3:0] o);
  assign o = Q;
endmodule
module mid #(parameter logic [3:0] P = '0) (output logic [3:0] o);
  leaf #(.Q(P)) l (.o);
endmodule
module top (output logic [3:0] o);
  localparam logic [3:0] X = pk::f(3);
  mid #(.P(X)) m (.o);
endmodule
