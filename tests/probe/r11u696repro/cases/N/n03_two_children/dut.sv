interface fi; logic v; modport rx (input v); endinterface
module c1 (fi.rx a [2], output logic y);
  assign y = a[0].v ^ a[1].v;
endmodule
module c2 (fi.rx s, output logic y);
  assign y = s.v;
endmodule
module top (output logic y, output logic z);
  fi arr [2] ();
  fi sc ();
  c1 u1 (.a(arr), .y(y));
  c2 u2 (.s(sc), .y(z));
endmodule
