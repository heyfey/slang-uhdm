module dut (output logic [2:0][7:0] w);
  localparam real R = 2.0;
  localparam int I = 3;
  assign w = '{I, R, I};
endmodule
