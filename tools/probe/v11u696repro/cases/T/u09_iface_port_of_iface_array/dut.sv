interface types; typedef struct packed { logic [3:0] d; } flit_t; logic q; endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] flit;
  modport receiver (input flit);
endinterface
module rx (types t [2], fi.receiver r, output logic y);
  assign y = r.flit[0].d[0];
endmodule
module top (output logic y);
  types t [2] ();
  fi #(.CH(1)) f (t[1]);
  rx u (t, f, y);
endmodule
