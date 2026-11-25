module dut(output logic [7:0] y);
  localparam int P = 5;
  localparam int Q = const'(P) + 1;
  assign y = Q;
endmodule
