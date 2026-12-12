interface bif #(parameter int W = 8);
  typedef logic [1:0][W-1:0] a_t;
  a_t a;
endinterface
module dut (input logic [15:0] d, output logic [15:0] q);
  bif i();
  assign i.a = d;
  assign q = i.a;
endmodule
