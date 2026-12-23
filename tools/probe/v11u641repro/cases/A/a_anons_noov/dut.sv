interface chan #(parameter type DT = struct packed { logic f; logic [2:0] g; }) ();
  DT data;
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o);
  chan c0 ();
  sink s (.ch(c0), .o(o));
endmodule
