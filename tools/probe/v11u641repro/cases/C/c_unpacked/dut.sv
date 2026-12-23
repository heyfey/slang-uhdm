interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct { logic f; logic [2:0] g; } up_t;
  chan #(.DT(up_t)) c0 ();
  assign o = c0.data.f;
endmodule
