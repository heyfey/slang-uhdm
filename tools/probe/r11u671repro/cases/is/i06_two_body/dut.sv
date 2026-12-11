module dut (output logic [7:0] o);
  parameter [1:0][7:0] P = 16'h1234;
  assign o = P[1];
endmodule
