module dut(output logic [31:0] o);
  localparam int B = $bits(time);
  assign o = B;
endmodule
