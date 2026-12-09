module dut(output logic [3:0] o);
  localparam real Q = 0.25;
  assign o = Q ? 3 : 5;
endmodule
