module dut(output logic o);
  localparam int Q = 2;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
