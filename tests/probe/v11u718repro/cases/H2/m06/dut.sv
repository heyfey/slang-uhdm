package pk;
  function automatic logic [3:0] f(int unsigned n);
    automatic logic [3:0] r;
    r = 0;
    for (int unsigned i = 0; i < 4; i++)
      r[i] = (i < n);
    return r;
  endfunction
  typedef logic [3:0] v_t;
  typedef struct packed { logic [1:0] h; logic [1:0] l; } s_t;
endpackage
module mid #(parameter pk::s_t P = '0) (output logic [3:0] o);
  assign o = P;
endmodule
module top (output logic [3:0] o);
  localparam logic [3:0] X = pk::f(3);
  mid #(.P(X)) m (.o);
endmodule
