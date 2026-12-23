interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module idle (interface port_a, input logic d, output logic q);
  assign q = d;
endmodule
module top (input logic d, output logic q);
  chan c0 ();
  idle u (.port_a(c0), .d(d), .q(q));
endmodule
