interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, input logic k, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v ^ k;
endmodule
`define CN .s(sc), .a(arr)
module top (input logic k, output logic y0, y1);
  fi sc ();
  fi arr [2] ();
  fi sc2 ();
  c u0 (.a(arr), .s(sc2), .k(k), .y(y0));
  c u1 (`CN, .k(k), .y(y1));
endmodule
