interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  typedef pay_t pay2_t;
  chan #(.DT(pay2_t)) c0 ();
  assign o = ^c0.data;
endmodule
