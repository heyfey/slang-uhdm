interface chan #(parameter type ET = logic, parameter type DT = ET) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.ET(pay_t)) c0 ();
  assign o = ^c0.data;
endmodule
