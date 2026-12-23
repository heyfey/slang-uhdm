interface chan #(parameter type DT = logic) ();
  DT data;
  modport rd (input data);
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  virtual chan #(.DT(pay_t)) vc;
  initial vc = c0;
  assign o = c0.data.f;
endmodule
