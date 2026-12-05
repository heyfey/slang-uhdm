module dut (output logic [31:0] o);
  localparam real A = 0.25;
  localparam real R = A * 4.0;
  assign o = 0;
endmodule
