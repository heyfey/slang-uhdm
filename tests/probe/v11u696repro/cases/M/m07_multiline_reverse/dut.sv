interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, input logic k, output logic y);
  assign y = a[0].v ^ a[1].v ^ s.v ^ k;
endmodule
module top (input logic k, output logic y);
  fi sc ();
  fi arr [2] ();
  c u0 (.y(y),
        .k(k),
        .s(sc),
    .a(arr));
endmodule
