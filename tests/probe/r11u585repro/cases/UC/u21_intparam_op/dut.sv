module dut (output logic [63:0] o);
  localparam int P = 5;
  assign o = $unsigned({P, 4'h3});
endmodule
