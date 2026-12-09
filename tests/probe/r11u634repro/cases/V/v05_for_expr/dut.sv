module dut #(parameter W = 4) (output logic [2*W-1:0] y);
  typedef logic [W/2-1:0] be_t;
  for (genvar i = 0; i < 2; i++) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y[W*i+:W] = be;
  end
endmodule
