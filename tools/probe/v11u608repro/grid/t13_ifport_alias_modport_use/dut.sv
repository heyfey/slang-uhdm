interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } flit_t;
endinterface
interface fi (types t);
  typedef t.flit_t flit_t;
  flit_t f;
  modport rx (input f);
endinterface
module m (fi.rx r, output logic [7:0] o);
  assign o = r.f;
endmodule
module top (output logic [7:0] o);
  types t();
  fi u(t);
  m mm(.r(u), .o(o));
  assign u.f = 8'h12;
endmodule
