interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a = '0;
endinterface
module dut (output logic [7:0] q);
  bif i();
  assign q = i.a;
endmodule
