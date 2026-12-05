module dut (output logic [15:0] o);
  assign o = $unsigned({6'o52, 4'h3});
endmodule
