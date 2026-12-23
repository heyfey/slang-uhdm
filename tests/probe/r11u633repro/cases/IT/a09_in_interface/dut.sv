interface types;
  typedef struct packed { logic [3:0] p; logic [3:0] d; } flit_t;
endinterface
interface fi (types t);
  typedef t.flit_t flit_t;
  flit_t flit;
endinterface
module top (input logic [7:0] f, output logic [3:0] y);
  types t();
  fi u (t);
  assign u.flit = f;
  assign y = u.flit.d;
endmodule
