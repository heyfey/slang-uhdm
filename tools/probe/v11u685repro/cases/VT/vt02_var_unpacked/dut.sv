interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a [2];
endinterface
module dut (input logic [7:0] d, output logic [7:0] q);
  bif i();
  assign i.a[0] = d;
  assign i.a[1] = d;
  assign q = i.a[0];
endmodule
