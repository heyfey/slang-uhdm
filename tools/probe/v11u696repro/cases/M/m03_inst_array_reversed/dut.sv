interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, input logic k, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v ^ k;
endmodule
module top (input logic k, output logic [1:0] y);
  fi sc ();
  fi arr [2] ();
  c u [2] (.s(sc), .a(arr), .k(k), .y(y));
endmodule
