module dut(output logic [7:0] y);
  typedef logic [1:0] be_t;
  for (genvar i = 0; i < 2; i++) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y[4*i+:4] = be;
  end
endmodule
