interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } flit_t;
endinterface
interface fi (types t);
  typedef t.flit_t flit_t;
  flit_t f;
endinterface
module top;
  types t();
  fi u(t);
  assign u.f = 8'h12;
endmodule
