module dut(output logic [7:0] o);
  localparam real Q = 0.0;
  localparam real R = 2.0;
  assign o = Q ? 8'd1 : R ? 8'd2 : 8'd3;
endmodule
