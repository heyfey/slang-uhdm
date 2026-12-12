interface types; typedef struct packed { logic [3:0] d; } flit_t; logic q; endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] flit;
  logic [CH-1:0] v;
endinterface
module rx (types t, fi r, output logic y);
  assign y = r.flit[0].d[0] ^ r.v[0];
endmodule
module top (output logic y);
  types t ();
  fi #(.CH(3)) f (t);
  rx u (.t(t), .r(f), .y(y));
endmodule
