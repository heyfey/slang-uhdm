interface ta; logic qa; endinterface
interface tb; logic qb; endinterface
interface fi (ta a, tb b);
  logic [3:0] flit;
  modport rx (input flit);
endinterface
module c (fi.rx r [2], output logic y);
  assign y = r[0].flit[0] ^ r[1].flit[1];
endmodule
module top (output logic y);
  ta a ();
  tb b ();
  fi f [2] (a, b);
  c u (.r(f), .y(y));
endmodule
