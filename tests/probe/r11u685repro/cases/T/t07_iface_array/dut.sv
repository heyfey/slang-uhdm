interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
endinterface
module dut (input logic [7:0] d, output logic [7:0] q);
  bif i[2]();
  assign i[0].a = d;
  assign i[1].a = d;
  assign q = i[0].a ^ i[1].a;
endmodule
