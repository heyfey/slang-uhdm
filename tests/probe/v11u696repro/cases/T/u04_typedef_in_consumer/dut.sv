interface types; typedef struct packed { logic [3:0] d; } flit_t; logic q; endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] flit;
  modport receiver (input flit);
endinterface
module rx (types t, fi.receiver r, output logic [3:0] y);
  typedef t.flit_t my_t;
  my_t loc;
  assign loc = r.flit[0];
  assign y = loc.d;
endmodule
module top (output logic [3:0] y);
  types t ();
  fi #(.CH(1)) f (t);
  rx u (t, f, y);
endmodule
