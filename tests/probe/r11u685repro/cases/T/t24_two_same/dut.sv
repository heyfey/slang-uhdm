interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
endinterface
module dut (input logic [7:0] d, output logic [7:0] q, output logic [7:0] r);
  bif i();
  bif j();
  assign i.a = d;
  assign j.a = d;
  assign q = i.a;
  assign r = j.a;
endmodule
