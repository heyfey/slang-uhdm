module dut(output logic o);
  localparam int Q = 2;
  assign o = !Q;
endmodule
