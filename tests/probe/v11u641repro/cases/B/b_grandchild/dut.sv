interface chan #(parameter type DT = logic) ();
  DT data;
  modport rd (input data);
endinterface
module leaf (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module mid (chan ch, output logic o);
  leaf l (.ch(ch), .o(o));
endmodule
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  mid m (.ch(c0), .o(o));
endmodule
