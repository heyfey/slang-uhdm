interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
endinterface
module sink (bif b, output logic [7:0] q);
  assign q = b.a;
endmodule
module dut (input logic [7:0] d, output logic [7:0] q, output logic [7:0] r);
  bif i();
  assign i.a = d;
  sink u (i, q);
  sink v (i, r);
endmodule
