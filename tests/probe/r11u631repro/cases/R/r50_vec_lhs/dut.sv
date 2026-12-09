module dut(output logic [7:0] o);
  localparam real Q = 0.25;
  assign o = Q ? 8'd3 : 8'd5;
endmodule
