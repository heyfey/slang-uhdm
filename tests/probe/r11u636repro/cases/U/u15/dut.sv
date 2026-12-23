module dut(output logic [25:0] o);
  localparam int unsigned Q = 5;
  localparam int unsigned P = Q + 1;
  assign o = P;
endmodule
