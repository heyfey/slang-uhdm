interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
endinterface
module m #(parameter int N = 8) (input logic [7:0] d, output logic [7:0] q);
  bif #(N) i();
  assign i.a = d;
  assign q = i.a;
endmodule
module dut (input logic [7:0] d, output logic [7:0] q, output logic [7:0] r);
  m #(8) u (d, q);
  m #(9) w (d, r);
endmodule
