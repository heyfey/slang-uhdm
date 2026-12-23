package pk;
  function automatic logic [3:0] f(int unsigned n);
    automatic logic [3:0] r;
    r = 0;
    for (int unsigned i = 0; i < 4; i++)
      r[i] = (i < n);
    return r;
  endfunction
  localparam logic [3:0] X = f(3);
endpackage
module mid #(parameter logic [3:0] P = '0) (output logic [3:0] o);
  assign o = P;
endmodule
module top (output logic [3:0] o);
  mid #(.P(pk::X)) m (.o);
endmodule
