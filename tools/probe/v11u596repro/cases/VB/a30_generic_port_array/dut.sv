interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module arr (interface pa [2], output logic [7:0] q);
  assign q = pa[0].data ^ pa[1].data;
endmodule
module top (output logic [7:0] q);
  chan cs [2] ();
  arr a (.pa(cs), .q(q));
endmodule
