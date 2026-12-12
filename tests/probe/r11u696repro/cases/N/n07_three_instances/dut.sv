interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v;
endmodule
module top (output logic [2:0] y);
  fi arr [2] ();
  fi sc ();
  c u1 (.a(arr), .s(sc), .y(y[0]));
  c u2 (.a(arr), .s(sc), .y(y[1]));
  c u3 (.s(sc), .a(arr), .y(y[2]));
endmodule
