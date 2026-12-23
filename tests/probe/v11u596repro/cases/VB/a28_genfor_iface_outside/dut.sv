interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module sink (interface port_a, output logic [7:0] q);
  assign q = port_a.data;
endmodule
module top (output logic [7:0] q [2]);
  for (genvar k = 0; k < 2; k++) begin : gl
    chan c0 ();
    sink s (.port_a(c0), .q(q[k]));
  end
endmodule
