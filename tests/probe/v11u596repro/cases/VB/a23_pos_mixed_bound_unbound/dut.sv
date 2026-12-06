interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module dual (interface pa, interface pb, output logic [7:0] q);
  assign q = pa.data ^ pb.data;
endmodule
module top (output logic [7:0] q);
  chan c0 ();
  chan ca [2] ();
  dual d (c0, ca[0], q);
endmodule
