module dut (output logic [31:0] o);
  localparam real A = $sqrt(4.0);
  localparam real R = A * 2.0;
  assign o = 0;
endmodule
