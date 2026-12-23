interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module leaf (interface lp, output logic [7:0] q);
  assign q = lp.data;
endmodule
module mid (interface mp_, output logic [7:0] q);
  leaf l (.lp(mp_), .q(q));
endmodule
module upper (interface up, output logic [7:0] q);
  mid m (.mp_(up), .q(q));
endmodule
module top (output logic [7:0] q);
  chan c0 ();
  upper u (.up(c0), .q(q));
endmodule
