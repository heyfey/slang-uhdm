interface fi #(parameter int CH = 2); logic [CH-1:0] v; modport rx (input v); endinterface
module c (fi.rx a [2], output logic y);
  for (genvar i = 0; i < 1; ++i) begin : g
    assign y = a[i].v[0];
  end
endmodule
module top (output logic y);
  fi #(.CH(1)) x [2] ();
  c u (.a(x), .y(y));
endmodule
