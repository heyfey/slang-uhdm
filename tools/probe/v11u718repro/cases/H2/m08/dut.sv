package pk;
  function automatic logic [3:0] f(int unsigned n);
    automatic logic [3:0] r;
    r = 'x;
    r[0] = n[0];
    return r;
  endfunction
endpackage
module mid #(parameter logic [3:0] P = '0) (output logic [3:0] o);
  assign o = P;
endmodule
module top (output logic [3:0] o);
  localparam logic [3:0] X = pk::f(3);
  mid #(.P(X)) m (.o);
endmodule
