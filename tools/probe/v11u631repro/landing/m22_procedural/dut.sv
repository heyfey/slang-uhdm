module dut (output logic [7:0] o);
  localparam real Q = 1.5;
  always_comb o = Q ? 8'd1 : 8'd2;
endmodule
