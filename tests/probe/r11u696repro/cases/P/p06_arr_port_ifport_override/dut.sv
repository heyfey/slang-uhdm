interface types; logic q; endinterface
interface fi #(parameter int CH = 2) (types t); logic [CH-1:0] v; modport rx (input v); endinterface
module c (fi.rx a [2], output logic y);
  assign y = a[0].v[0];
endmodule
module top (output logic y);
  types t ();
  fi #(.CH(1)) x [2] (t);
  c u (.a(x), .y(y));
endmodule
