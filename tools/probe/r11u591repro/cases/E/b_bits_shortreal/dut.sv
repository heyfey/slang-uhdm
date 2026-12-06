module dut(output logic [31:0] o);
  localparam int B = $bits(shortreal);
  assign o = B;
endmodule
