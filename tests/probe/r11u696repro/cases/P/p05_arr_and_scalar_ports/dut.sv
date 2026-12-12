interface fi #(parameter int CH = 2); logic [CH-1:0] v; modport rx (input v); endinterface
module c (fi.rx a [2], fi.rx s, output logic y);
  assign y = a[0].v[0] ^ s.v[0];
endmodule
module top (output logic y);
  fi #(.CH(1)) x [2] ();
  fi #(.CH(2)) z ();
  c u (.a(x), .s(z), .y(y));
endmodule
