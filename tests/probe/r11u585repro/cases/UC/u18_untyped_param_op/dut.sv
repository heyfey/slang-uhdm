module dut (output logic [15:0] o);
  localparam P = 4'h5;
  assign o = $unsigned({P, 4'h3});
endmodule
