interface types; logic q; modport m (input q); endinterface
interface fi (types.m t);
  logic [3:0] flit;
  modport rx (input flit);
endinterface
module c (fi.rx r [2], output logic y);
  assign y = r[0].flit[0] ^ r[1].flit[2];
endmodule
module top (output logic y);
  types t ();
  fi f [2] (t);
  c u (.r(f), .y(y));
endmodule
