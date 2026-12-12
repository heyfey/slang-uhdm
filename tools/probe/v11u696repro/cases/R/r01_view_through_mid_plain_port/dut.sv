interface fi #(parameter int CH = 2);
  typedef struct packed { logic [3:0] d; logic e; } flit_t;
  flit_t [CH-1:0] flit;
  modport receiver (input flit);
endinterface
module leaf (fi.receiver r, output logic y);
  assign y = r.flit[0].e;
endmodule
module mid (fi r, output logic y);
  leaf l0 (.r(r), .y(y));
endmodule
module top (output logic y);
  fi #(.CH(1)) r1 ();
  mid m0 (.r(r1), .y(y));
endmodule
