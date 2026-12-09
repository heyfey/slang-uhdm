interface chan #(parameter type DT = logic) ();
  DT data;
  modport rd (input data);
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o1, output logic o2);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  chan #(.DT(logic [5:0])) c1 ();
  sink s1 (.ch(c0), .o(o1));
  sink s2 (.ch(c1), .o(o2));
endmodule
