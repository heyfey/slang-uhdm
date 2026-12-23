interface fi; logic v; modport rx (input v); modport tx (output v); endinterface
module c (input logic k, fi.rx a [2], fi.rx s, fi.tx d, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v ^ k;
  assign d.v = k;
endmodule
module top (input logic k, output logic y0, y1, y2);
  fi sc ();
  fi arr [2] ();
  fi d0 ();
  fi d1 ();
  fi d2 ();
  fi other [2] ();
  assign sc.v = k;
  for (genvar i = 0; i < 2; ++i) begin : g
    assign arr[i].v = k;
    assign other[i].v = ~k;
  end
  c u0 (.y(y0), .d(d0), .s(sc), .a(arr), .k(k));
  c u1 (k, other, sc, d1, y1);
  c u2 (.s(sc), .k, .a(arr), .d(d2), .y(y2));
endmodule
