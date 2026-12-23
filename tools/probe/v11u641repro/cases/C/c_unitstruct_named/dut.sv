typedef struct packed { logic f; logic [2:0] g; } pay_t;
interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  chan #(.DT(pay_t)) c0 ();
  assign o = ^c0.data;
endmodule
