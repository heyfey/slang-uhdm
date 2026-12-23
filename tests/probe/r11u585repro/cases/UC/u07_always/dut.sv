module dut (output logic [15:0] o);
  always_comb o = $unsigned({4'h5, 4'h3});
endmodule
