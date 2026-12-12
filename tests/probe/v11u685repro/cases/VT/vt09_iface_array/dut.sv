interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
endinterface
module dut (input logic [7:0] d, output logic [7:0] q);
  bif #(6) i [3] ();
  assign i[0].a = d[5:0];
  assign i[2].a = d[5:0];
  assign q = i[0].a ^ i[2].a;
endmodule
