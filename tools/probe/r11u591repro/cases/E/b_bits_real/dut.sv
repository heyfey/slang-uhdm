module dut(output logic [31:0] o);
  localparam int B = $bits(real);
  assign o = B;
endmodule
