interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
typedef struct packed { logic f; logic [2:0] g; } pay_t;
interface top_if ();
  chan #(.DT(pay_t)) c0 ();
endinterface
module dut (output logic o);
  top_if t ();
  assign o = ^t.c0.data;
endmodule
