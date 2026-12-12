interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
  modport rx (input a);
endinterface
module sink (bif.rx b, output logic [7:0] q);
  assign q = b.a;
endmodule
module dut (input logic [7:0] d, output logic [7:0] q);
  bif i();
  assign i.a = d;
  sink u (.b(i), .q(q));
endmodule
