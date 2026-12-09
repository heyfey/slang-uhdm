module dut(output logic [1:0] o);
  localparam real Q = 0.25;
  assign o[0] = Q ? 1'b1 : 1'b0;
  assign o[1] = 1'b0;
endmodule
