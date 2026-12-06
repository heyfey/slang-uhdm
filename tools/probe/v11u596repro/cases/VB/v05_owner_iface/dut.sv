interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
interface wrapif (interface inner);
  logic z;
  assign z = inner.vld;
endinterface
module top (output logic z);
  chan c0 ();
  wrapif w (.inner(c0));
  assign z = w.z;
endmodule
