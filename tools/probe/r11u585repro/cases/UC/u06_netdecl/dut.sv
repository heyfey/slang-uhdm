module dut (output logic [15:0] o);
  wire [15:0] w = $unsigned({4'h5, 4'h3});
  assign o = w;
endmodule
