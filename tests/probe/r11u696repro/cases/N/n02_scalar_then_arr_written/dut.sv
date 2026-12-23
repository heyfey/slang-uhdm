interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v;
endmodule
module top (output logic y);
  fi arr [2] ();
  fi sc ();
  c u (.s(sc), .a(arr), .y(y));
endmodule
