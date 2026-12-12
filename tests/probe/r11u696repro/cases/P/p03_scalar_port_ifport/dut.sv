interface types; logic q; endinterface
interface fi (types t); logic v; modport rx (input v); endinterface
module c (fi.rx s, output logic y);
  assign y = s.v;
endmodule
module top (output logic y);
  types t ();
  fi x (t);
  c u (.s(x), .y(y));
endmodule
