interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v;
endmodule
module top (output logic [2:0] y);
  fi arr [2] ();
  fi sc ();
  for (genvar k = 0; k < 3; ++k) begin : g
    c u (.a(arr), .s(sc), .y(y[k]));
  end
endmodule
