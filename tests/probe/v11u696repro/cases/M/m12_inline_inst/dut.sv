interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, input logic k, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v ^ k;
endmodule
module top (input logic k, output logic y0, y1);
  fi sc0 ();
  fi arr0 [2] ();
  fi sc1 ();
  fi arr1 [2] ();
  c u0 (.s(sc0), .a(arr0), .k(k), .y(y0));
  c u1 (.s(sc1), .a(arr1), .k(k), .y(y1));
endmodule
