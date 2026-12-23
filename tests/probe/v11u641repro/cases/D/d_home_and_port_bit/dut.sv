interface chan #(parameter type DT = bit [1:0]) ();
  DT data;
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o, output logic p);
  chan #(.DT(int)) c0 ();
  sink s (.ch(c0), .o(o));
  assign p = ^c0.data;
endmodule
