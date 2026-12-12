interface bif;
  typedef logic a_t;
  a_t a;
endinterface
module dut (input logic d, output logic q);
  bif i();
  assign i.a = d;
  assign q = i.a;
endmodule
