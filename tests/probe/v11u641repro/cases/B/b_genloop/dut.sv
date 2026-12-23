interface chan #(parameter type DT = logic) ();
  DT data;
  modport rd (input data);
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic [1:0] o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  for (genvar i = 0; i < 2; i++) begin : gl
    chan #(.DT(pay_t)) c0 ();
    sink s (.ch(c0), .o(o[i]));
  end
endmodule
