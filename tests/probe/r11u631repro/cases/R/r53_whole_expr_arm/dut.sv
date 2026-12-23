module dut(output logic [7:0] o);
  localparam real Q = 1.0;
  localparam int P = 4;
  assign o = Q ? P + 1 : 0;
endmodule
