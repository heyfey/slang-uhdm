interface chan #(parameter type DT = logic, parameter int W = 1) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t), .W(2)) c0 ();
  assign o = ^c0.data;
endmodule
