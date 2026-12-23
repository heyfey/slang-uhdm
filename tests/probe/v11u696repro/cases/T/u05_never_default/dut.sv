interface types; typedef struct packed { logic [3:0] d; } flit_t; logic q; endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] flit;
  logic [CH-1:0] v;
  modport receiver (input flit, v);
endinterface
module rx (types t, fi.receiver r, output logic y);
  assign y = r.flit[0].d[0] ^ r.v[0];
endmodule
module top (output logic y0, y1);
  types t ();
  fi #(.CH(1)) f1 (t);
  fi #(.CH(3)) f3 (t);
  rx u0 (t, f1, y0);
  rx u1 (.t(t), .r(f3), .y(y1));
endmodule
