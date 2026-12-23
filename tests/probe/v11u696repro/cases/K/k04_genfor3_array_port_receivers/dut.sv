interface types; logic q; endinterface
interface fi (types t);
  logic [3:0] flit;
  modport rx (input flit);
endinterface
module c (fi.rx r [2], output logic y);
  assign y = r[0].flit[0] ^ r[1].flit[1];
endmodule
module top (output logic y [3]);
  types t ();
  fi f [2] (t);
  for (genvar i = 0; i < 3; ++i) begin : g
    c u (.r(f), .y(y[i]));
  end
endmodule
