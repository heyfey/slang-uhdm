interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { int f; } pi_t;
  chan #(.DT(pi_t)) c0 ();
  assign o = ^c0.data;
endmodule
