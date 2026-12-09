interface chan #(parameter type DT = logic) ();
  DT data;
endinterface
module dut (output logic o);
  typedef struct packed { bit f; bit [2:0] g; } pb_t;
  chan #(.DT(pb_t)) c0 ();
  assign o = ^c0.data;
endmodule
