module dut (output logic [15:0] o);
  localparam logic [3:0] P = 4'h5;
  assign o = $unsigned({P[3:0], 4'h3});
endmodule
