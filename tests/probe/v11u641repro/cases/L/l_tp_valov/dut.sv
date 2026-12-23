interface chan #(parameter type DT = logic, parameter int W = 1) ();
  DT data;
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o);
  chan #(.W(4)) c0 ();
  sink s (.ch(c0), .o(o));
endmodule
