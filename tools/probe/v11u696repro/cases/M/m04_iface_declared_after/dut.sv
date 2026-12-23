interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, input logic k, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v ^ k;
endmodule
module top (input logic k, output logic y);
  c u0 (.s(sc), .a(arr), .k(k), .y(y));
  fi arr [2] ();
  fi sc ();
endmodule
