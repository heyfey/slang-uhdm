module dut(output logic [7:0] o);
  localparam real Q = 1.0;
  assign o = Q ? '1 : '0;
endmodule
