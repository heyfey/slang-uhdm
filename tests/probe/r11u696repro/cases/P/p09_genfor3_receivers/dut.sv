interface types; logic q; endinterface
interface fi (types t); logic v; modport rx (input v); endinterface
module c (fi.rx a [2], output logic y);
  assign y = a[1].v;
endmodule
module top (output logic [2:0] y);
  types t ();
  fi x [2] (t);
  for (genvar k = 0; k < 3; ++k) begin : g
    c u (.a(x), .y(y[k]));
  end
endmodule
