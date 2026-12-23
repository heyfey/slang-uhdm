module dut (output logic [15:0] o);
  localparam logic [7:0] P = 8'h5a;
  assign o = $unsigned({P[3:0], 4'h3});
endmodule
