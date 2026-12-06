interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module both (chan t, interface g, output logic [7:0] q);
  assign q = t.data ^ g.data;
endmodule
module top (output logic [7:0] q);
  chan c0 ();
  both b (.t(c0), .g(c0), .q(q));
endmodule
