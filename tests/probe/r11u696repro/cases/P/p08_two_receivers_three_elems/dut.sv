interface types; logic q; endinterface
interface fi (types t); logic v; modport rx (input v); endinterface
module c (fi.rx a [3], output logic y);
  assign y = a[0].v;
endmodule
module top (output logic [1:0] y);
  types t ();
  fi x [3] (t);
  c u (.a(x), .y(y[0]));
  c w (.a(x), .y(y[1]));
endmodule
