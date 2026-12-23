interface fi; logic v; modport rx (input v); endinterface
module c (fi.rx s1, fi.rx s2, output logic y);
  assign y = s1.v ^ s2.v;
endmodule
module top (output logic y);
  fi a ();
  fi b ();
  c u (.s2(b), .s1(a), .y(y));
endmodule
