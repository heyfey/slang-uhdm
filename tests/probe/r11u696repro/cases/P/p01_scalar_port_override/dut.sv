interface fi #(parameter int CH = 2); logic [CH-1:0] v; modport rx (input v); endinterface
module c (fi.rx s, output logic y);
  assign y = s.v[0];
endmodule
module top (output logic y);
  fi #(.CH(1)) x ();
  c u (.s(x), .y(y));
endmodule
