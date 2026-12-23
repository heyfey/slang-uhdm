interface chan #(parameter type DT = logic) ();
  DT data;
  modport rd (input data);
endinterface
interface outer (chan ch);
  logic q;
  assign q = ^ch.data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  outer w (.ch(c0));
  assign o = w.q;
endmodule
