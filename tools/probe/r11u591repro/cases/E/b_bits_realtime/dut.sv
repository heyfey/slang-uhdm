module dut(output logic [31:0] o);
  localparam int B = $bits(realtime);
  assign o = B;
endmodule
