interface fif #(parameter int K = 1);
  logic v;
  modport rx (input v);
endinterface
module sink (fif.rx r, output logic o);
  assign o = r.v;
endmodule
module dut (input logic a, output logic o);
  fif #(.K(2)) i();
  assign i.v = a;
  sink u (i, o);
endmodule
