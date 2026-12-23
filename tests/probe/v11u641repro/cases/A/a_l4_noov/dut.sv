package pk;
  typedef logic [3:0] w_t;
endpackage
interface chan #(parameter type DT = logic [3:0]) ();
  DT data;
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o);
  chan c0 ();
  sink s (.ch(c0), .o(o));
endmodule
