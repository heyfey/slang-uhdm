interface types; logic q; endinterface
interface fi (types t);
  logic [3:0] flit;
  modport rx (input flit);
endinterface
module c (fi.rx r [1], output logic y);
  assign y = r[0].flit[0];
endmodule
module top (output logic y);
  types t ();
  fi f [1] (t);
  c u (.r(f), .y(y));
endmodule
