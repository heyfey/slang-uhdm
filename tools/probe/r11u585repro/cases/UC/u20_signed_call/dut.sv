module dut (output logic [15:0] o);
  assign o = $signed({4'h5, 4'h3});
endmodule
