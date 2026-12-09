interface chan #(parameter type DT = logic) ();
  DT data, d2;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  assign o = ^c0.data ^ ^c0.d2;
endmodule
