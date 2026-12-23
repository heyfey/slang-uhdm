interface bif #(parameter int W = 4);
  typedef logic signed [1:0][W-1:0] a_t;
  a_t a;
endinterface
module dut (input logic [7:0] d, output logic [7:0] q);
  bif i();
  bif #(3) j();
  assign i.a = d;
  assign j.a = d[5:0];
  assign q = i.a ^ j.a;
endmodule
