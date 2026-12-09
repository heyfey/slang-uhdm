typedef struct packed { logic f; logic [2:0] g; } pay_t;
interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut #(parameter type P = pay_t) (output logic o);
  chan #(.DT(P)) c0 ();
  assign o = ^c0.data;
endmodule
