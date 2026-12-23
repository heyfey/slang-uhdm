module dut (output logic [15:0] o);
  localparam P = 5;
  assign o = $unsigned({P[3:0], 4'h3});
endmodule
