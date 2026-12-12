interface types #(parameter int W = 4); typedef logic [W-1:0] flit_t; logic q; endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] flit;
  modport receiver (input flit);
endinterface
module rx (types t, fi.receiver r, output logic y);
  assign y = r.flit[0][0];
endmodule
module top (output logic y);
  types #(.W(8)) t ();
  fi #(.CH(1)) f (t);
  rx u (t, f, y);
endmodule
