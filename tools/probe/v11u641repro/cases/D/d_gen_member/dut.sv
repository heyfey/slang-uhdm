interface chan #(parameter type DT = logic) ();
  if (1) begin : g
    DT data;
  end
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.g.data;
endmodule
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  sink s (.ch(c0), .o(o));
endmodule
