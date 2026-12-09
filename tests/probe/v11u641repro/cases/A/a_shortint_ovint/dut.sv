interface chan #(parameter type DT = shortint) ();
  DT data;
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o);
  chan #(.DT(int)) c0 ();
  sink s (.ch(c0), .o(o));
endmodule
