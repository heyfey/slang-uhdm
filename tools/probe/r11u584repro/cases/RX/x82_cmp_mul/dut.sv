module dut (output logic [31:0] o);
  localparam real R = (1.5 > 1.0) * 2.0;
  assign o = 0;
endmodule
