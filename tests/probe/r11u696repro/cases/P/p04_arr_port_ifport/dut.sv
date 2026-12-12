interface types; logic q; endinterface
interface fi (types t); logic v; modport rx (input v); endinterface
module c (fi.rx a [2], output logic y);
  assign y = a[0].v;
endmodule
module top (output logic y);
  types t ();
  fi x [2] (t);
  c u (.a(x), .y(y));
endmodule
