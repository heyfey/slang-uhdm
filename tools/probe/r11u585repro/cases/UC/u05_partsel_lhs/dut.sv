module dut (output logic [15:0] o);
  assign o[11:0] = $unsigned({4'h5, 4'h3});
  assign o[15:12] = 4'h0;
endmodule
