interface ta; logic qa; endinterface
interface fi (ta a);
  logic [3:0] flit;
  modport rx (input flit);
endinterface
module c (fi.rx r [2], fi.rx s [2], output logic y);
  assign y = r[0].flit[0] ^ s[1].flit[1];
endmodule
module top (output logic y);
  ta a0 ();
  ta a1 ();
  fi f [2] (a0);
  fi h [2] (a1);
  c u (.s(h), .r(f), .y(y));
endmodule
