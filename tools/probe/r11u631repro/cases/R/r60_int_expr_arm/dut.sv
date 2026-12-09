module dut(output logic [7:0] o);
  localparam int Q = 1;
  localparam int P = 4;
  assign o = Q ? P + 1 : 0;
endmodule
