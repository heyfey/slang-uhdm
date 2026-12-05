module dut (output logic [15:0] o);
  assign o = $unsigned({4'h5, 4'h3}) + 16'h1;
endmodule
