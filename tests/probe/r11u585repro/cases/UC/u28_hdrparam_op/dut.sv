module dut #(parameter logic [3:0] P = 4'h5) (output logic [15:0] o);
  assign o = $unsigned({P, 4'h3});
endmodule
