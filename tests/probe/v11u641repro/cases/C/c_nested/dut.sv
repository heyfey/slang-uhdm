interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; struct packed { logic x; logic y; } n; } pn_t;
  chan #(.DT(pn_t)) c0 ();
  assign o = ^c0.data;
endmodule
