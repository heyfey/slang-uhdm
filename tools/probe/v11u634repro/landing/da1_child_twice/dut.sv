module c(output logic [3:0] y);
  typedef logic [1:0] be_t;
  if (1) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
module dut(output logic [3:0] y, z);
  c u0(y);
  c u1(z);
endmodule
