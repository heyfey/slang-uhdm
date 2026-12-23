interface chan #(parameter type DT) ();
  DT data;
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o);
  chan #(.DT(logic [1:0])) c0 ();
  sink s (.ch(c0), .o(o));
endmodule
