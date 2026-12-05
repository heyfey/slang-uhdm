module dut (output logic [3:0] o);
  assign o = $unsigned({4'h5, 4'h3});
endmodule
