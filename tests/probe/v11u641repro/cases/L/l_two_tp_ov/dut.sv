interface chan #(parameter type DT = logic, parameter type ET = int) ();
  DT data;
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o);
  chan #(.ET(byte)) c0 ();
  sink s (.ch(c0), .o(o));
endmodule
