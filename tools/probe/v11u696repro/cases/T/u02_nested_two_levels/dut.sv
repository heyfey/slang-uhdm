interface base_if; typedef logic [5:0] w_t; logic q; endinterface
interface types (base_if b); typedef b.w_t flit_t; logic q; endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] flit;
  modport receiver (input flit);
endinterface
module rx (types t, fi.receiver r, output logic y);
  assign y = r.flit[0][0];
endmodule
module top (output logic y);
  base_if b ();
  types t (b);
  fi #(.CH(1)) f (t);
  rx u (t, f, y);
endmodule
