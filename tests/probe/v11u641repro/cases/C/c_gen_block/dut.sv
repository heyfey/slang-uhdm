interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  if (1) begin : gb
    chan #(.DT(pay_t)) c0 ();
  end
  assign o = ^gb.c0.data;
endmodule
