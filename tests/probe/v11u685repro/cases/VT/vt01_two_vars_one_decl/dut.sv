interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a, b;
endinterface
module dut (input logic [7:0] d, output logic [7:0] q);
  bif i();
  bif #(.W(16)) j();
  assign i.a = d;
  assign i.b = d;
  assign j.a = {d, d};
  assign q = i.a ^ i.b ^ j.a[7:0];
endmodule
