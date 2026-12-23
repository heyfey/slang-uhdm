interface bif #(parameter int W = 8, parameter int L = 2);
  typedef logic [W*L-1:L] a_t;
  a_t a;
endinterface
module dut (input logic [15:0] d, output logic [15:0] q);
  bif i();
  assign i.a = d;
  assign q = i.a;
endmodule
