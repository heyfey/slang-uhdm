interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  typedef struct packed { logic [1:0] h; logic k; } qq_t;
  chan #(.DT(pay_t)) c0 ();
  chan #(.DT(qq_t)) c1 ();
  assign o = ^c0.data ^ ^c1.data;
endmodule
