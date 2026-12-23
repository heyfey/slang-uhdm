interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, input logic k, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v ^ k;
endmodule
module top (input logic k, output logic y0, y1);
  fi sc ();
  fi arr [2] ();
  fi sc2 ();
  fi arr2 [2] ();
  if (1) begin : gb
    c u1 (.s(sc2), .a(arr2), .k(k), .y(y1));
  end
  c u0 (.s(sc), .a(arr), .k(k), .y(y0));
endmodule
