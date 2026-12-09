interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 [2] ();
  assign o = ^c0[1].data;
endmodule
