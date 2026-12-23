module dut(output logic [31:0] o);
  typedef logic [7:0][1:0] pair_t;
  for (genvar k = 0; k < 3; k++) begin : g
    pair_t e;
  end
endmodule
