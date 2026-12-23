module dut (output logic [7:0] o);
  always_comb begin
    o = '0;
    for (int unsigned i = 0; i < 4; ++i)
      o[i] = 1'b1;
    for (int unsigned i = 0; i < 2; ++i)
      o[i+4] = 1'b1;
  end
endmodule
